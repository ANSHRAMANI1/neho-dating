import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/infrastructure/models/responses/contact_report_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import '../../../infrastructure/commons/constants/app_constants.dart';
import '../../../infrastructure/commons/constants/app_routes.dart';
import '../../../infrastructure/commons/constants/font_constant.dart';
import '../../../infrastructure/commons/constants/image_constants.dart';
import '../../../infrastructure/commons/constants/method_constants.dart';
import '../../../infrastructure/commons/constants/storage_constants.dart';
import '../../../infrastructure/commons/constants/validator_constant.dart';
import '../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import '../../../infrastructure/models/custome_response/profil_data_model.dart';
import '../../../infrastructure/shared/shared_preference_service.dart';
import '../../common_widgets/neho_app_theme.dart';
import '../../common_widgets/neho_custom_button.dart';
import '../../common_widgets/neho_custom_glass_effect_button.dart';
import '../../common_widgets/neho_custom_text_form_field.dart';
import '../../commons/text_widgets/base/custom_base_text_widget.dart';

class SettingScreenController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  SettingScreenController({required this.authenticationAPIRepository});
  RxBool profileLoader = false.obs;
  RxBool activityStatus = false.obs;
  RxBool reasonSelected = false.obs;
  RxBool postReportContactLoader = false.obs;
  RxInt themeIndex = 3.obs;

  // NEW
  bool isUserScrolling = false;
  UserDataModel? userData;
  Future<void> getUserData() async {
    String? userDetailJson = await SharedPreferenceService.getUserDetail;
    if (userDetailJson != null && userDetailJson.isNotEmpty) {
      userData = userDataModelFromJson(userDetailJson);
      contactTopicEmail.text=userData!.email.toString();
      update();
    } else {
      log("User details not found in SharedPreferences");
    }
  }
  @override
  void onInit() {
    getUserData();
    loadThemeIndex();
    loadJsonData();
    emailFocusNode.value.addListener(() {
      adjustSheetHeight();
    });
    reportFocusNode.value.addListener(() {
      adjustSheetHeight();
    });

    update();
    contactTopicReport.addListener(() {
      topicText.value = contactTopicReport.text;
    });

    contactTopicEmail.addListener(() {
      emailText.value = contactTopicEmail.text;
    });

    super.onInit();
  }

  RxInt selectedTheme = 2.obs; // 0 = dark, 1 = light, 2 = system

  /// 🔹 Load saved theme index
  Future<void> loadThemeIndex() async {
    int? savedIndex = await SharedPreferenceService.getIntValue(StorageConstants.themeIndex);

    selectedTheme.value = savedIndex ?? 2;

    update();
  }

  /// 🔹 Save theme + apply theme
  Future<void> changeTheme(int index) async {
    selectedTheme.value = index;

    await SharedPreferenceService.saveIntValue(StorageConstants.themeIndex, index);

    // Apply theme mode
    if (index == 0) {
      Get.changeThemeMode(ThemeMode.dark);
    } else if (index == 1) {
      Get.changeThemeMode(ThemeMode.light);
    } else {
      Get.changeThemeMode(ThemeMode.system);
    }

    update();
  }
  PostContactReportResponseModel? postReportContactResponseModel;
  Rx<PostContactReportResponseModel>
  afterAPICallPostReportContactResponseModel =
      PostContactReportResponseModel().obs;
  postReportContactAPI({required BuildContext context,required String email,required String message}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    postReportContactLoader.value = true;
    update();

    final response = await authenticationAPIRepository
        .postContactReportRepo(
      context: context,
      postContactReportRequestModel:
        {
          "email": email,
          "message": message,
        }
     ,
    );

    if (response == null) {
      postReportContactLoader.value = false;
      update();
      return;
    }

    postReportContactResponseModel = response;

    if (context.mounted&&postReportContactResponseModel?.success==true) {
      MethodConstants.showCustomToastNotification(
        message: postReportContactResponseModel!.message.toString(),
        status: 0,
        title: AppConstants.successText.tr,
        toastColor: customColors.successColor!,
        context: context,
      );
    }

    postReportContactLoader.value = false;
    update();

  }

  // Reactive profile model
  Rx<ProfileDataModel?> profile = Rx<ProfileDataModel?>(null);

  Future<void> loadJsonData() async {
    profileLoader.value = true;
    update();

    final String response = await rootBundle.loadString('assets/jsons/profile_screen.json');

    profileLoader.value = false;
    profile.value = ProfileDataModel.fromJson(jsonDecode(response));
    update();
  }

  List<String> deleteReasonList = [
    AppConstants.deleteReason1.tr,
    AppConstants.deleteReason2.tr,
    AppConstants.deleteReason3.tr,
    AppConstants.deleteReason4.tr,
  ];
  RxList<String> deleteReasonSelected = <String>[].obs;

  void updateDeleteReason(String value) {
    deleteReasonSelected.assignAll([value]);
    // myOpeningMove.value.text = value;
    reasonSelected.value = true;
    update();
  }

  RxDouble sheetHeight = 430.0.obs;
  void adjustSheetHeight() {
    final isKeyboardOpen = emailFocusNode.value.hasFocus || reportFocusNode.value.hasFocus;
    sheetHeight.value = isKeyboardOpen ? 750 : 450;
  }

  Rx<FocusNode> emailFocusNode = FocusNode().obs;
  Rx<FocusNode> reportFocusNode = FocusNode().obs;
  TextEditingController contactTopic = TextEditingController();
  TextEditingController contactTopicReport = TextEditingController();
  TextEditingController contactTopicEmail = TextEditingController();
  final GlobalKey<FormState> contactTopicFormKey = GlobalKey<FormState>();
  RxString topicText = "".obs;
  RxString emailText = "".obs;
  List<String> contactTopicList = [
    AppConstants.contactUsTopic1.tr,
    AppConstants.contactUsTopic2.tr,
    AppConstants.contactUsTopic3.tr,
    AppConstants.contactUsTopic4.tr,
    AppConstants.contactUsTopic5.tr,
  ];
  RxList<String> contactTopicSelected = <String>[].obs;


  RxBool logoutLoader = false.obs;

  RxMap<String, dynamic> afterAPILogOutResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? logOutResponseModel;
  logOutAPI({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    logoutLoader.value = true;
    update();

    logOutResponseModel = await authenticationAPIRepository
        .logoutCallRepo(
      context: context,
    );

    if (logOutResponseModel != null) {
      afterAPILogOutResponseModel.value = logOutResponseModel!;

      log(
        "verifyOtpResponseModelToJson : ${jsonEncode(afterAPILogOutResponseModel)}",
      );

      if (afterAPILogOutResponseModel["message"] != null ) {

        await SharedPreferenceService.clearPreference();
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.logoutSuccess.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }
        Get.toNamed(RoutesConstants.loginScreen);
        // Get.toNamed(RoutesConstants.resetPasswordSuccessScreen);
      }
      logoutLoader.value = false;
      update();
    } else {
      logoutLoader.value = false;
      update();
    }
  }
  RxBool deleteAccountLoader = false.obs;

  RxMap<String, dynamic> afterAPIDeleteAccountResponseModel =
      <String, dynamic>{}.obs;
  Map<String, dynamic>? deleteAccountResponseModel;
  deleteAccountAPI({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    deleteAccountLoader.value = true;
    update();

    deleteAccountResponseModel = await authenticationAPIRepository
        .deleteUserDataRepo(
      context: context,
    );

    if (deleteAccountResponseModel != null) {
      afterAPIDeleteAccountResponseModel.value = deleteAccountResponseModel!;

      log(
        "deleteAccount : ${jsonEncode(afterAPIDeleteAccountResponseModel)}",
      );

      if (afterAPIDeleteAccountResponseModel["message"] != null ) {

        await SharedPreferenceService.clearPreference();
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.deleteAccountSuccess.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }
        Get.toNamed(RoutesConstants.loginScreen);
        // Get.toNamed(RoutesConstants.resetPasswordSuccessScreen);
      }
      deleteAccountLoader.value = false;
      update();
    } else {
      deleteAccountLoader.value = false;
      update();
    }
  }

  void updateContactTopic(String value, BuildContext context, customColors) {
    contactTopicSelected.assignAll([value]);
    contactTopic.text = value;
    Get.back();
    showNehoCommonGlassBottomSheet(
      context: context,
      title: contactTopic.text,
      height: 400,
      // height: MediaQuery.of(context).viewInsets.bottom > 0 ? 750 : 400,
      child: Form(
        key: contactTopicFormKey,
        child: Column(
          children: [
            NehoCustomTextFormField(
              textEditingController: contactTopicReport,
              hintText: AppConstants.describeWhatWrong.tr,
              maxLine: 4,

              focusNode: reportFocusNode.value,
              hasFocus: reportFocusNode.value.hasFocus,
              customValidator: (value) {
                return ValidatorConstant.validateName(value: value);
              },
            ),
            SizedBox(height: 12),
            NehoCustomTextFormField(
              textEditingController: contactTopicEmail,
              hintText: AppConstants.enterEmail.tr,
              maxLine: 1,
              prefixIconPath: ImageConstants.emailIcon,
              focusNode: emailFocusNode.value,
              hasFocus: emailFocusNode.value.hasFocus,
              customValidator: (value) {
                return ValidatorConstant.validateEmail(value: value);
              },
            ),
            SizedBox(height: 36),
            Obx(() {
              final hasTopic = topicText.value.isNotEmpty;
              final hasEmail = emailText.value.isNotEmpty;

              return (hasTopic && hasEmail)
                  ? NehoCustomButton(
                      buttonText: AppConstants.save.tr,loading: postReportContactLoader.value,
                      onCustomButtonTap: () async {
                        if (contactTopicFormKey.currentState!.validate()) {
                           await postReportContactAPI(context: context,email: contactTopicEmail.text,message: "${contactTopic.text}\n ${contactTopicReport.text}");
                          Get.back();
                          contactTopicReport.clear();
                          contactTopicEmail.clear();
                        }
                      },
                      isPrimary: true,
                    )
                  : Container(
                      height: 56,
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(16.0))),
                        color: customColors.toggleColor?.withAlpha(50),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomBaseTextWidget(
                            title: AppConstants.save.tr,
                            titleColor: customColors.onBoardDescColor,
                            fontSize: 16,
                            fontFamily: FontConstant.archivoMedium,
                          ),
                        ],
                      ),
                    );
            }),
          ],
        ),
      ),
    );
    contactTopicSelected.value = [];
    // reasonSelected.value = true;
    update();
  }

  Future<void> showNehoCommonGlassBottomSheet({required BuildContext context, required Widget child, double? height, String? title}) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      // constraints: BoxConstraints(minHeight: 0, maxHeight: height ?? MediaQuery.of(context).size.height * 0.45),
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: GlassContainer(
            height: height,
            width: MediaQuery.of(context).size.width,
            gradient: LinearGradient(
              colors: [Colors.white.withValues(alpha: 0.8), Colors.white.withValues(alpha: 0.6), Colors.white.withValues(alpha: 0.4)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderGradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.4),
                Colors.white.withValues(alpha: 0.2),
                Colors.transparent,
                Colors.white.withValues(alpha: 0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: const [0.0, 0.5, 0.6, 1.0],
            ),
            blur: 10.0,
            borderWidth: 1,
            shadowColor: Colors.transparent,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),

            child: Column(
              children: [
                // TOP HANDLE
                Padding(
                  padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                  child: Container(
                    width: 40,
                    height: 6,
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                      color: customColors.toggleColor?.withValues(alpha: 0.6),
                    ),
                  ),
                ),

                // CLOSE BUTTON
                Container(
                  height: 64,
                  padding: const EdgeInsets.only(right: 16, left: 16, top: 4),
                  child: Row(
                    mainAxisAlignment: title != null ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
                    children: [
                      title != null
                          ? CustomBaseTextWidget(
                              title: title,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoMedium,
                              fontSize: 20,
                            )
                          : SizedBox(),
                      NehoCustomGlassEffectButton2(onTap: () => Navigator.pop(navigatorContext), imagePath: ImageConstants.closeIcon),
                    ],
                  ),
                ),

                // MAIN USER CONTENT
                Expanded(
                  child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 16), child: child),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
