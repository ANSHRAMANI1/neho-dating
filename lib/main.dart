import 'dart:developer';
import 'dart:io';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/behaviour/behaviour.dart';
import 'package:neho_app/app_links_deep.dart';
import 'package:neho_app/infrastructure/commons/constants/app_pages.dart';
import 'package:neho_app/infrastructure/commons/constants/storage_constants.dart';
import 'package:neho_app/infrastructure/deep_link/deep_link_service.dart';
import 'package:neho_app/infrastructure/lang/translation_service.dart';
import 'package:neho_app/infrastructure/shared/network/no_internet_view.dart';
import 'package:neho_app/infrastructure/shared/revenuecat_service.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';

// ✅ Import new services
import 'package:neho_app/infrastructure/services/fcm_service.dart';
import 'package:neho_app/infrastructure/services/notification_service.dart';

import 'UI/screens/voice_call_flow/api_services.dart';
import 'UI/screens/voice_call_flow/call_controller.dart';

void main() async {
  debugPrint("🚀🚀🚀 MAIN FUNCTION STARTED 🚀🚀🚀");
  isMainAppRunning = true;
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize Firebase
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: Platform.isAndroid
            ? "AIzaSyC6g6P57l0K-BeCdM7XBHaZNN_rkNVLu0k"
            : "AIzaSyDdCspiBiOYNbILRSwxiJBNbA1iblmvKms",
        appId: Platform.isAndroid
            ? "1:652488492256:android:ffc3286395e8ce0260bc85"
            : "1:652488492256:ios:0a9393ffdae61d7960bc85",
        messagingSenderId: "652488492256",
        projectId: "neho-dating",
        storageBucket: "neho-dating.firebasestorage.app",
      ),
    );
    log("✅ Firebase Initialized");

    // Initialize FCM Service
    await FCMService.instance.initialize();
    log("✅ FCM Service Initialized");

    // Initialize Awesome Notifications
    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'call_channel',
          channelName: 'Call Notifications',
          channelDescription: 'Incoming call notifications',
          defaultColor: Colors.green,
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          locked: true,
          defaultRingtoneType: DefaultRingtoneType.Ringtone,
          enableVibration: true,
          enableLights: true,
          criticalAlerts: true,
        ),
        NotificationChannel(
          channelKey: 'missed_call_channel',
          channelName: 'Missed Call Notifications',
          channelDescription: 'Notification channel for missed calls',
          importance: NotificationImportance.High,
          defaultColor: Color(0xFFFF0000),
          ledColor: Colors.white,
        ),
      ],
      debug: true,
    );

    await AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
      if (!isAllowed) {
        AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });

    // Setup Notification Listeners
    NotificationService.instance.setupListeners();
    log("✅ Notification Service Configured");

    // Initialize Deep Link Service
    await Get.putAsync(() => DeepLinkService().init());

    // Initialize API Service
    log("🏗️ Initializing ApiService...");
    Get.put(ApiService(), permanent: true);

    // Initialize Call Controller
    log("🏗️ Initializing CallController...");
    Get.put(CallController(), permanent: true);

    // Load environment variables
    await dotenv.load(fileName: ".env");

    // Initialize RevenueCat
    await RevenueCatService.instance.init();
    log("✅ RevenueCat Initialized");

  } catch (e, stack) {
    log("❌ Critical Initialization Error: $e");
    log(stack.toString());
  }

  HttpOverrides.global = MyHttpOverrides();

  // Load theme preference
  int themeNoIndex = 0;
  try {
    themeNoIndex = await SharedPreferenceService.getIntValue(StorageConstants.themeIndex) ?? 0;
  } catch (e) {
    log("⚠️ Failed to load theme pref: $e");
  }

  ThemeMode initialMode;
  switch (themeNoIndex) {
    case 0:
      initialMode = ThemeMode.light;
      break;
    case 1:
      initialMode = ThemeMode.light;
      break;
    default:
      initialMode = ThemeMode.light;
  }

  log("🚀 Calling runApp()");
  runApp(MyApp(initialMode));
}

class MyApp extends StatefulWidget {
  final ThemeMode initialMode;
  const MyApp(this.initialMode, {super.key});

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  late ThemeMode themeMode;
  final AppLinksDeepLink appLinksDeepLink = AppLinksDeepLink.instance;

  @override
  void initState() {
    super.initState();
    themeMode = widget.initialMode;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkPendingCall();
    });
  }

  void checkPendingCall() async {
    debugPrint("🔄🔄🔄 checkPendingCall() STARTED");
    log("🔄 checkPendingCall() STARTED");
    try {
      // Clear SharedPreferences to prevent duplicate processing
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final pendingDataStr = prefs.getString('pending_call_data');

      if (pendingDataStr != null) {
        await prefs.remove('pending_call_data');
        log("🗑️ Cleared pending_call_data");
      }

      // Wait for app initialization
      debugPrint("⏳ Waiting 2 seconds for app initialization...");
      await Future.delayed(Duration(seconds: 2));
      debugPrint("✅ 2-second delay completed");

      // Check Deep Link Service
      final deepLinkService = Get.find<DeepLinkService>();
      deepLinkService.checkPendingCall();

      // Check Initial Notification Action
      if (hasProcessedNotificationInForeground) {
        log("🚫 Skipping - already processed in foreground");
        return;
      }

      final initialAction = await AwesomeNotifications().getInitialNotificationAction(removeFromActionEvents: true);
      debugPrint("🔔 Checking initialAction: ${initialAction != null ? 'FOUND' : 'NULL'}");
      
      if (initialAction != null && initialAction.payload?['type'] == 'incoming_call') {
        debugPrint('🔔🔔🔔 App launched via Notification');
        log('🔔 App launched via Notification: ${initialAction.buttonKeyPressed}');

        final payload = initialAction.payload!;
        final inviteData = {
          'type': 'call_invite',
          'call_id': payload['call_id'] ?? payload['channel_name'],
          'caller_id': payload['caller_id'],
          'caller_name': payload['caller_name'],
          'caller_image': payload['caller_image'],
          'call_type': payload['call_type'],
          'channel_name': payload['channel_name'],
          'rtc_token': payload['token'],
        };

        final callController = Get.find<CallController>();

        if (initialAction.buttonKeyPressed == 'ACCEPT') {
          debugPrint('✅✅✅ ACCEPT button pressed');
          callController.handleRTMMessage(inviteData, payload['caller_id'] ?? '', fromColdStart: true);
          await Future.delayed(Duration(milliseconds: 300));
          await callController.acceptIncomingCall(context);
          log('✅ acceptIncomingCall completed');
        } else if (initialAction.buttonKeyPressed == 'REJECT') {
          log('❌ REJECT button pressed');
          callController.handleRTMMessage(inviteData, payload['caller_id'] ?? '', fromColdStart: true);
          await callController.rejectIncomingCall();
        } else {
          log('📱 Notification body tapped');
          callController.handleRTMMessage(inviteData, payload['caller_id'] ?? '', fromColdStart: false);
        }

        log("✅ checkPendingCall() FINISHED");
        return;
      }

      if (pendingDataStr != null) {
        log("⚠️ Found stale data in SharedPreferences: $pendingDataStr");
      }

      log('✅ checkPendingCall() FINISHED');
    } catch (e, stackTrace) {
      log('❌ Error checking pending call: $e');
      log(stackTrace.toString());
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (themeMode == mode) return;
    setState(() => themeMode = mode);
    final val = mode == ThemeMode.system
        ? 2
        : mode == ThemeMode.light
            ? 1
            : 0;
    await SharedPreferenceService.saveIntValue(StorageConstants.themeIndex, val);
  }

  @override
  Widget build(BuildContext context) {
    appLinksDeepLink.initDeepLinks();

    return ToastificationWrapper(
      config: ToastificationConfig(
        maxTitleLines: 2,
        maxDescriptionLines: 6,
        marginBuilder: (context, alignment) =>
            const EdgeInsets.fromLTRB(0, 16, 0, 110),
      ),
      child: GetMaterialApp(
        builder: (context, child) {
          final padding = MediaQuery.of(context).padding;
          return Overlay(
            initialEntries: [
              OverlayEntry(
                builder: (context) {
                  return NotificationListener<OverscrollIndicatorNotification>(
                    onNotification: (OverscrollIndicatorNotification overscroll) {
                      overscroll.disallowIndicator();
                      return true;
                    },
                    child: Padding(
                      padding: EdgeInsets.only(bottom: padding.bottom),
                      child: NoInternet(widget: child!),
                    ),
                  );
                },
              ),
            ],
          );
        },
        debugShowCheckedModeBanner: false,
        themeMode: themeMode,
        theme: NehoAppTheme().lightTheme,
        darkTheme: NehoAppTheme().darkTheme,
        getPages: AppPages.routes,
        // initialRoute: RoutesConstants.splashScreen,
        initialRoute: AppPages.initial,
        locale: TranslationService.locale,
        translations: TranslationService(),
        scrollBehavior: MyBehavior(),
      ),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}
