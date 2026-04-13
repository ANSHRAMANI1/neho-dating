// ignore_for_file: unnecessary_import

import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/controller/card_stack_swiper_controller.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/enums.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/daily_cosmic_tip_section/daily_cosmic_tip_controller.dart';
import 'package:neho_app/UI/screens/profile_setup_section/custom_widgets/bottom_sheet_decoration_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/profile_data_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/report_response_model.dart';
import 'package:neho_app/infrastructure/shared/network/internet_connection_controller.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:package_info_plus/package_info_plus.dart';

class MainHomeSwipeController extends GetxController
    with GetSingleTickerProviderStateMixin {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  MainHomeSwipeController({required this.authenticationAPIRepository});

  RxInt selectedIndex = 0.obs;
  RxBool astroBg = false.obs;

  RxBool apiCallLoader = true.obs;
  RxBool apiCosmicCallLoader = true.obs;

  RxBool noData = false.obs;
  RxBool noCosmicData = false.obs;

  MatchedUsersResponseModel? matchedUsersResponseModel;
  Rx<MatchedUsersResponseModel> afterApiCallMatchedUsersResponseModel =
      MatchedUsersResponseModel().obs;

  MatchedUsersResponseModel? matchedCosmicUsersResponseModel;
  Rx<MatchedUsersResponseModel> afterApiCallMatchedCosmicUsersResponseModel =
      MatchedUsersResponseModel().obs;

  UserDataModel storedUserDataModel = UserDataModel();

  RxList<MatchedUserModel> matchedUserModelList = <MatchedUserModel>[].obs;
  RxList<MatchedUserModel> matchedCosmicUserModelList =
      <MatchedUserModel>[].obs;

  RxBool swipingRight = false.obs;
  RxBool swipingLeft = false.obs;
  RxBool swipingCosmicLeft = false.obs;
  RxBool swipingCosmicRight = false.obs;
  RxString currentVersion = ''.obs;
  RxString currentLiveVersion = ''.obs;
  RxString minimumVersion = ''.obs;
  RxString packageName = ''.obs;
  RxString userId = ''.obs;
  RxString messages = ''.obs;

  final Rx<CardStackSwiperController> cardStackSwiperController =
      CardStackSwiperController().obs;
  final Rx<CardStackSwiperController> cardCosmicStackSwiperController =
      CardStackSwiperController().obs;

  RxInt generalCurrentIndex = 0.obs;
  RxInt cosmicCurrentIndex = 0.obs;

  Rx<ScrollController> scrollController = ScrollController().obs;
  Rx<ScrollController> scrollCosmicController = ScrollController().obs;

  RxBool showWidget = false.obs;
  RxBool showCosmicWidget = false.obs;
  LocationModel? locationModel;

  /*RxInt currentGeneralPageNo = 1.obs;
  RxInt currentCosmicPageNo = 1.obs;*/
  RxBool forceUpdateAvailable = false.obs;
  RxBool updateAvailable = false.obs;
  ProfileDataResponseModel? profileDataResponseModel;
RxString reportResponse="".obs;
  RxInt currentCosmicIndex = 0.obs;
  RxBool filterEnable = false.obs;
  RxBool reportSuccess = false.obs;

  TextEditingController reportDes=TextEditingController();
  FocusNode reportNode=FocusNode();

  RxBool reportUserLoader = false.obs;
  ReportResponseModel? reportUserResponseModel;
  Rx<ReportResponseModel?> afterAPIReportUserResponseModel = ReportResponseModel().obs;
  List<String> reportsList = [
    AppConstants.reportsOption1.tr,
    AppConstants.reportsOption2.tr,
    AppConstants.reportsOption3.tr,
    AppConstants.reportsOption4.tr,
    AppConstants.reportsOption5.tr,
  ];
  RxList<String> reportSelected = <String>[].obs;
  void updateReport(String value,BuildContext context,String userId,) {
    reportSelected.assignAll([value]);

    messages.value=value;
    update();
  }
  @override
  void dispose() {
    cardStackSwiperController.value.dispose();
    super.dispose();
  }



  @override
  Future<void> onInit() async {
    scrollController.value.addListener(() {
      if (scrollController.value.position.pixels >
          MediaQuery.of(Get.context!).size.width &&
          !(showWidget.value)) {
        showWidget.value = true;
        update();
      } else if (scrollController.value.position.pixels <=
          MediaQuery.of(Get.context!).size.width &&
          showWidget.value) {
        showWidget.value = false;
        update();
      }
    });
    scrollCosmicController.value.addListener(() {
      if (scrollCosmicController.value.position.pixels >
          MediaQuery.of(Get.context!).size.width &&
          !(showCosmicWidget.value)) {
        showCosmicWidget.value = true;
        update();
      } else if (scrollCosmicController.value.position.pixels <=
          MediaQuery.of(Get.context!).size.width &&
          showCosmicWidget.value) {
        showCosmicWidget.value = false;
        update();
      }
    });
    log("onInit qqqqqqqq");
    noData.value = false;
    update();
    matchedUserModelList.clear();
    generalCurrentIndex.value = 0;
    await  loadProfileAndMatchedData(scoreType: "general", context: Get.context!);

    profileDataResponseModel = await authenticationAPIRepository
        .getProfileDataRepo(context: Get.context!);
    log(
      "User data response model ==> ${profileDataResponseModel?.appConfiguration?.lastSupportedVersion ?? '0.0.0'}",
    );
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    currentVersion = packageInfo.version.obs;
    currentLiveVersion =
        (profileDataResponseModel?.appConfiguration?.appCurrentVersion ??
                '0.0.0')
            .obs;
    minimumVersion =
        (profileDataResponseModel?.appConfiguration?.lastSupportedVersion ??
                '0.0.0')
            .obs;
    packageName = packageInfo.packageName.obs;
    forceUpdateAvailable = isUpdateAvailable(
      currentVersion.value,
      minimumVersion.value,
    ).obs;
    updateAvailable = isUpdateAvailable(
      currentVersion.value,
      currentLiveVersion.value,
    ).obs;
    String? fcmToken = await FirebaseMessaging.instance.getToken();
    log("fcmToken : $fcmToken");
    update();
    log("Update available on user mobile device ==> $updateAvailable");
    GeolocatorPlatform.instance.checkPermission().then((permission) {
      if (permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse) {
        MethodConstants.handleLocationData().then((locationData) {
          locationModel = locationData;
          update();
        });
      } else {
        GeolocatorPlatform.instance.requestPermission();
      }

    });

    update();
    super.onInit();
  }


  reportUserAPI({
    required BuildContext context,
    required String userId,
    required bool cotextPerfect,
    required String message,
    required MyCustomColors customColors,
  }) async {
    // ✅ Check if context is still mounted BEFORE starting
    if (!context.mounted) {
      log("❌ Context not mounted - aborting report");
      return;
    }

    reportUserLoader.value = true;
    update();

    reportUserResponseModel = await authenticationAPIRepository.reportsUserDataRepo(
      context: context,
      reportsUserRequestModel: {
        "report_message": message,
        "reported_user_id": userId
      },cotextPerfect: cotextPerfect
    );

    reportUserLoader.value = false;
    update();

    if (reportUserResponseModel != null) {
      afterAPIReportUserResponseModel.value = reportUserResponseModel!;
      log("afterAPIReportUserResponseModel : ${jsonEncode(afterAPIReportUserResponseModel)}");

      // ✅ Check context again BEFORE showing toast
      if (!context.mounted) {
        log("❌ Context not mounted after API - skipping toast");
        return;
      }

      if (reportUserResponseModel?.success == true) {
        reportSuccess.value=true;
        reportResponse.value= reportUserResponseModel?.message??'';

        reportDes.clear();
        reportSelected.clear();
        messages.value = '';
        reportNode.unfocus();
        update();
      } else {
        reportResponse.value=reportUserResponseModel?.message??"You have already reported this user. Your previous report is being reviewed.";
        reportSuccess.value=false;
        update();
      }
    }
  }
  loadProfileAndMatchedData({
    required BuildContext context,
    required String scoreType,
  }) async {
    String? getUserDetailString = await SharedPreferenceService.getUserDetail;
    if (getUserDetailString != null) {
      storedUserDataModel = userDataModelFromJson(getUserDetailString);
      InternetConnectionController internetConnectionController = Get.put(
        InternetConnectionController(),
      );
      if (storedUserDataModel.reasonForJoining != null &&
          storedUserDataModel.reasonForJoining!.isNotEmpty &&
          storedUserDataModel.reasonForJoining ==
              AppConstants.checkCompatibilityPartnerText.tr) {
        if (internetConnectionController.isInternetConnected.value) {
          showModalBottomSheet(
            context: Get.context!,
            backgroundColor: Colors.transparent,
            builder: (navigatorContext) {
              final customColors = Theme.of(
                context,
              ).extension<MyCustomColors>()!;
              return BottomSheetDecorationWidget(
                height: 410,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                      child: Container(
                        width: 40,
                        height: 6,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.all(
                              Radius.circular(3),
                            ),
                          ),
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      height: 40,
                      padding: const EdgeInsets.only(
                        right: 16,
                        left: 16,
                        top: 4,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(child: Container()),
                          NehoCustomGlassEffectButton(
                            onTap: () {
                              Navigator.pop(navigatorContext);
                            },
                            imagePath: ImageConstants.closeIcon,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 32.0,
                          right: 32,
                          bottom: 32,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(ImageConstants.cosmicCompareHome),
                            Column(
                              children: [
                                CustomBaseTextWidget(
                                  title: AppConstants
                                      .checkCompatibilityYourPartnerText
                                      .tr,
                                  fontFamily: FontConstant.archivoSemiBold,
                                  titleColor: customColors.onBoardTitleColor,
                                  fontSize: 20,
                                  titleTextAlign: TextAlign.center,
                                ),
                                SizedBox(height: 4),
                                CustomBaseTextWidget(
                                  title: AppConstants
                                      .checkCompatibilityPartnerDescText
                                      .tr,
                                  fontFamily: FontConstant.archivoRegular,
                                  titleColor: customColors.onBoardTitleColor,
                                  fontSize: 14,
                                  titleTextAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: NehoCustomButton(
                        buttonText: AppConstants.checkNow.tr,
                        isPrimary: true,
                        onCustomButtonTap: () {
                          Get.toNamed(
                            RoutesConstants.checkCompatibilityPartnerScreen,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }
      }
      if (internetConnectionController.isInternetConnected.value &&
          (forceUpdateAvailable.value || updateAvailable.value)) {
        showModalBottomSheet(
          context: Get.context!,
          backgroundColor: Colors.transparent,
          isDismissible: false,
          enableDrag: false,
          builder: (navigatorContext) {
            final customColors = Theme.of(context).extension<MyCustomColors>()!;
            return BottomSheetDecorationWidget(
              height: 430,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                    child: Container(
                      width: 40,
                      height: 6,
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.all(
                            Radius.circular(3),
                          ),
                        ),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  !forceUpdateAvailable.value
                      ? Container(
                          height: 40,
                          padding: const EdgeInsets.only(
                            right: 16,
                            left: 16,
                            top: 4,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(child: Container()),
                              NehoCustomGlassEffectButton(
                                onTap: () {
                                  Navigator.pop(navigatorContext);
                                },
                                imagePath: ImageConstants.closeIcon,
                              ),
                            ],
                          ),
                        )
                      : SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 70,
                          width: 53,
                          child: SvgPicture.asset(ImageConstants.updateIcon),
                        ),
                        Column(
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.updateAvailable.tr,
                              fontFamily: FontConstant.archivoSemiBold,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 24,
                              titleTextAlign: TextAlign.center,
                            ),
                            SizedBox(height: 4),
                            CustomBaseTextWidget(
                              title: AppConstants.updateAvailableDesc.tr,
                              fontFamily: FontConstant.archivoRegular,
                              titleColor: customColors.onBoardDescColor,
                              fontSize: 16,
                              titleTextAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: NehoCustomButton(
                      buttonText: AppConstants.updateNow.tr,
                      isPrimary: true,
                      onCustomButtonTap: () {
                        Get.toNamed(
                          RoutesConstants.checkCompatibilityPartnerScreen,
                        );
                      },
                    ),
                  ),
                  if (!forceUpdateAvailable.value)
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 16.0,
                        right: 16,
                        bottom: 16,
                      ),
                      child: NehoCustomButton(
                        buttonText: AppConstants.iDoLater.tr,
                        secondary: true,
                        onCustomButtonTap: () {
                          Navigator.pop(navigatorContext);
                        },
                      ),
                    ),
                ],
              ),
            );
          },
        );
      }
      if (context.mounted) {
        loadMainData(context: context, scoreType: scoreType);
      }
    } else {
      noData.value = true;
      update();
    }

    showCosmicWidget.value = false;
    showWidget.value = false;
    update();
  }

  loadMainData({
    required BuildContext context,
    required String scoreType,
  }) async {
    if (scoreType == "general") {
      apiCallLoader.value = true;
      update();

      String paramString =
          "?${storedUserDataModel.preferredMeetingGender!.map((e) => "genders=$e").join("&")}&score_type=$scoreType${(locationModel != null && locationModel!.latitude != null && locationModel!.longitude != null ? "&current_latitude=${locationModel!.latitude}&current_longitude=${locationModel!.longitude}" : "")}${(filterEnable.value ? ((AppConstants.basicFilterRequestModel.distance != null ? "&max_distance=${AppConstants.basicFilterRequestModel.distance}" : "") + (AppConstants.basicFilterRequestModel.minAge != null ? "&min_age=${AppConstants.basicFilterRequestModel.minAge}" : "") + (AppConstants.basicFilterRequestModel.maxAge != null ? "&max_age=${AppConstants.basicFilterRequestModel.maxAge}" : "") + (AppConstants.advanceFilterRequestModel.relationshipGoal != null ? "&${AppConstants.advanceFilterRequestModel.relationshipGoal!.map((e) => "looking_for=$e").join("&")}" : "") + (AppConstants.advanceFilterRequestModel.interests != null ? "&${AppConstants.advanceFilterRequestModel.interests!.map((e) => "interests=$e").join("&")}" : "") + (AppConstants.advanceFilterRequestModel.minHeight != null ? "&min_height=${AppConstants.advanceFilterRequestModel.minHeight}" : "") + (AppConstants.advanceFilterRequestModel.maxHeight != null ? "&max_height=${AppConstants.advanceFilterRequestModel.maxHeight}" : "") + (AppConstants.advanceFilterRequestModel.workout != null ? "&workout=${AppConstants.advanceFilterRequestModel.workout}" : "") + (AppConstants.advanceFilterRequestModel.drinking != null ? "&drinking=${AppConstants.advanceFilterRequestModel.drinking}" : "") + (AppConstants.advanceFilterRequestModel.smoking != null ? "&smoking=${AppConstants.advanceFilterRequestModel.smoking}" : "") + (AppConstants.advanceFilterRequestModel.starSign != null ? "&star_sign=${AppConstants.advanceFilterRequestModel.starSign}" : "") + (AppConstants.advanceFilterRequestModel.religion != null ? "&religion=${AppConstants.advanceFilterRequestModel.religion}" : "")) : "")}";

      log("paramString main API : $paramString");

      matchedUsersResponseModel = await authenticationAPIRepository
          .getTopMatchedUsersDataRepo(
            context: context,
            paramString: paramString,
          );

      if (matchedUsersResponseModel != null) {
        afterApiCallMatchedUsersResponseModel.value =
            matchedUsersResponseModel!;

        if (afterApiCallMatchedUsersResponseModel.value.matches != null &&
            afterApiCallMatchedUsersResponseModel.value.matches!.isNotEmpty) {
          matchedUserModelList.value =
              afterApiCallMatchedUsersResponseModel.value.matches!;
          noData.value = false;
          apiCallLoader.value = false;
          update();

          if ((afterApiCallMatchedUsersResponseModel.value.hasMore != null &&
                  afterApiCallMatchedUsersResponseModel.value.hasMore!) &&
              (afterApiCallMatchedUsersResponseModel.value.nextCursor != null &&
                  afterApiCallMatchedUsersResponseModel
                      .value
                      .nextCursor!
                      .isNotEmpty)) {
            if (context.mounted) {
              Future.delayed(Duration(seconds: 5)).then((value) {
                if (context.mounted) {
                  loadAndAddGeneralData(
                    context: context,
                    paramString: paramString,
                    page:
                        afterApiCallMatchedUsersResponseModel.value.nextCursor!,
                  );
                }
              });
            }
          }
        } else {
          apiCallLoader.value = false;
          noData.value = true;
          update();
        }
      } else {
        apiCallLoader.value = false;
        noData.value = true;
        update();
      }
    } else {
      apiCosmicCallLoader.value = true;
      update();

      String paramString =
          "?${storedUserDataModel.preferredMeetingGender!.map((e) => "genders=$e").join("&")}&score_type=$scoreType${(locationModel != null && locationModel!.latitude != null && locationModel!.longitude != null ? "&current_latitude=${locationModel!.latitude}&current_longitude=${locationModel!.longitude}" : "")}${(filterEnable.value ? ((AppConstants.basicFilterRequestModel.distance != null ? "&max_distance=${AppConstants.basicFilterRequestModel.distance}" : "") + (AppConstants.basicFilterRequestModel.minAge != null ? "&min_age=${AppConstants.basicFilterRequestModel.minAge}" : "") + (AppConstants.basicFilterRequestModel.maxAge != null ? "&max_age=${AppConstants.basicFilterRequestModel.maxAge}" : "") + (AppConstants.advanceFilterRequestModel.relationshipGoal != null ? "&${AppConstants.advanceFilterRequestModel.relationshipGoal!.map((e) => "looking_for=$e").join("&")}" : "") + (AppConstants.advanceFilterRequestModel.interests != null ? "&${AppConstants.advanceFilterRequestModel.interests!.map((e) => "interests=$e").join("&")}" : "") + (AppConstants.advanceFilterRequestModel.minHeight != null ? "&min_height=${AppConstants.advanceFilterRequestModel.minHeight}" : "") + (AppConstants.advanceFilterRequestModel.maxHeight != null ? "&max_height=${AppConstants.advanceFilterRequestModel.maxHeight}" : "") + (AppConstants.advanceFilterRequestModel.workout != null ? "&workout=${AppConstants.advanceFilterRequestModel.workout}" : "") + (AppConstants.advanceFilterRequestModel.drinking != null ? "&drinking=${AppConstants.advanceFilterRequestModel.drinking}" : "") + (AppConstants.advanceFilterRequestModel.smoking != null ? "&smoking=${AppConstants.advanceFilterRequestModel.smoking}" : "") + (AppConstants.advanceFilterRequestModel.starSign != null ? "&star_sign=${AppConstants.advanceFilterRequestModel.starSign}" : "") + (AppConstants.advanceFilterRequestModel.religion != null ? "&religion=${AppConstants.advanceFilterRequestModel.religion}" : "")) : "")}";

      log("paramString main API : $paramString");

      matchedCosmicUsersResponseModel = await authenticationAPIRepository
          .getTopMatchedUsersDataRepo(
            context: context,
            paramString: paramString,
          );

      if (matchedCosmicUsersResponseModel != null) {
        afterApiCallMatchedCosmicUsersResponseModel.value =
            matchedCosmicUsersResponseModel!;

        if (afterApiCallMatchedCosmicUsersResponseModel.value.matches != null &&
            afterApiCallMatchedCosmicUsersResponseModel
                .value
                .matches!
                .isNotEmpty) {
          matchedCosmicUserModelList.value =
              afterApiCallMatchedCosmicUsersResponseModel.value.matches!;
          noCosmicData.value = false;
          apiCosmicCallLoader.value = false;
          update();

          if ((afterApiCallMatchedCosmicUsersResponseModel.value.hasMore !=
                      null &&
                  afterApiCallMatchedCosmicUsersResponseModel.value.hasMore!) &&
              (afterApiCallMatchedCosmicUsersResponseModel.value.nextCursor !=
                      null &&
                  afterApiCallMatchedCosmicUsersResponseModel
                      .value
                      .nextCursor!
                      .isNotEmpty)) {
            if (context.mounted) {
              Future.delayed(Duration(seconds: 5)).then((value) {
                if (context.mounted) {
                  loadAndAddCosmicData(
                    context: context,
                    paramString: paramString,
                    page: afterApiCallMatchedCosmicUsersResponseModel
                        .value
                        .nextCursor!,
                  );
                }
              });
            }
          }
        } else {
          apiCosmicCallLoader.value = false;
          noCosmicData.value = true;
          update();
        }
      } else {
        apiCosmicCallLoader.value = false;
        noCosmicData.value = true;
        update();
      }
    }
  }

  static bool isUpdateAvailable(String current, String latest) {
    List<int> currentParts = current.split('.').map(int.parse).toList();
    List<int> latestParts = latest.split('.').map(int.parse).toList();

    for (int i = 0; i < 3; i++) {
      int currentPart = i < currentParts.length ? currentParts[i] : 0;
      int latestPart = i < latestParts.length ? latestParts[i] : 0;

      if (latestPart > currentPart) return true;
      if (latestPart < currentPart) return false;
    }

    return false;
  }

  bool onSwipe(
    int previousIndex,
    int? currentPageIndex,
    CardStackSwiperDirection direction,
  ) {
    debugPrint(
      'The card $previousIndex was swiped to the ${direction.name}. Now the card $currentPageIndex is on top',
    );

    swipingRight.value = false;
    swipingLeft.value = false;

    if (currentPageIndex != null) {
      generalCurrentIndex.value = currentPageIndex;
      update();
      authenticationAPIRepository
          .postSwipeDataRepo(
            context: Get.context!,
            postSwipeRequestModel: {
              "matched_profile_user_id": matchedUserModelList
                  .elementAt(previousIndex)
                  .userId,
              "swipe_type": direction == CardStackSwiperDirection.top
                  ? "cosmic_boost"
                  : direction.name,
            },
          )
          .then((swipeUserResponseModel) {
            if (swipeUserResponseModel != null) {
              if ((swipeUserResponseModel.isMutualMatch != null &&
                      swipeUserResponseModel.isMutualMatch!) &&
                  (swipeUserResponseModel.matchedUser != null)) {
                Get.toNamed(
                  RoutesConstants.matchUserScreen,
                  arguments: swipeUserResponseModel.matchedUser,
                );
              }
            }
          });

    } else {
      authenticationAPIRepository
          .postSwipeDataRepo(
            context: Get.context!,
            postSwipeRequestModel: {
              "matched_profile_user_id": matchedUserModelList
                  .elementAt(previousIndex)
                  .userId,
              "swipe_type": direction == CardStackSwiperDirection.top
                  ? "cosmic_boost"
                  : direction.name,
            },
          )
          .then((swipeUserResponseModel) {
            if (swipeUserResponseModel != null) {
              if ((swipeUserResponseModel.isMutualMatch != null &&
                      swipeUserResponseModel.isMutualMatch!) &&
                  (swipeUserResponseModel.matchedUser != null)) {
                Get.toNamed(
                  RoutesConstants.matchUserScreen,
                  arguments: swipeUserResponseModel.matchedUser,
                );
              }
            }
          });
      noData.value = true;
      update();
    }

    return true;
  }

  bool onCosmicSwipe(
    int previousIndex,
    int? currentPageIndex,
    CardStackSwiperDirection direction,
    bool isCosmicScreen,
      BuildContext context
  ) {
    debugPrint(
      'The card $previousIndex was swiped to the ${direction.name}. Now the card $currentPageIndex is on top',
    );
    DailyCosmicTipController dailyCosmicTipController = Get.put(DailyCosmicTipController(authenticationAPIRepository: Get.find()));

    swipingCosmicRight.value = false;
    swipingCosmicLeft.value = false;

    if (currentPageIndex != null) {
      cosmicCurrentIndex.value = currentPageIndex;
      update();
      authenticationAPIRepository
          .postSwipeDataRepo(
            context: Get.context!,
            postSwipeRequestModel: {
              "matched_profile_user_id": matchedCosmicUserModelList.isNotEmpty ? matchedCosmicUserModelList
                  .elementAt(previousIndex)
                  .userId: dailyCosmicTipController.matchedUserModelList?.value.userId,
              "swipe_type": direction == CardStackSwiperDirection.top
                  ? "cosmic_boost"
                  : direction.name,
            },
          )
          .then((swipeUserResponseModel) {
            if (swipeUserResponseModel != null) {
              if ((swipeUserResponseModel.isMutualMatch != null &&
                      swipeUserResponseModel.isMutualMatch!) &&
                  (swipeUserResponseModel.matchedUser != null)) {
                Get.toNamed(
                  RoutesConstants.matchUserScreen,
                  arguments: swipeUserResponseModel.matchedUser,
                );
              }
            }
          });
    } else {
      authenticationAPIRepository
          .postSwipeDataRepo(
            context: context,
            postSwipeRequestModel: {
              "matched_profile_user_id": matchedCosmicUserModelList.isNotEmpty ? matchedCosmicUserModelList
                  .elementAt(previousIndex)
                  .userId : dailyCosmicTipController.matchedUserModelList?.value.userId,
              "swipe_type": direction == CardStackSwiperDirection.top
                  ? "cosmic_boost"
                  : direction.name,
            },
          )
          .then((swipeUserResponseModel) {
            if (swipeUserResponseModel != null) {
              if ((swipeUserResponseModel.isMutualMatch != null &&
                      swipeUserResponseModel.isMutualMatch!) &&
                  (swipeUserResponseModel.matchedUser != null)) {
                Get.toNamed(
                  RoutesConstants.matchUserScreen,
                  arguments: swipeUserResponseModel.matchedUser,
                );
              }
            }
          });
      noCosmicData.value = true;
      update();
    }
    log(
      "User authentication repo data ===> $isCosmicScreen",
    );
    // if(DailyCosmicTipController(authenticationAPIRepository: Get.find()).initialized){
    if(isCosmicScreen ||
        (dailyCosmicTipController.matchedUserModelList != null &&
            matchedCosmicUserModelList.isNotEmpty &&
            dailyCosmicTipController.matchedUserModelList?.value.userId == matchedCosmicUserModelList.elementAt(previousIndex).userId)){

      dailyCosmicTipController.afterAPIDailyCosmicTipModel.value.isSwiped = true;
      dailyCosmicTipController.matchedUserModelList = null;
      dailyCosmicTipController.update();
    }
    // }

    return true;
  }

  bool onUndo(
    int? previousIndex,
    int currentIndex,
    CardStackSwiperDirection direction,
  ) {
    debugPrint('The card $currentIndex was undod from the ${direction.name}');
    return true;
  }

  loadAndAddGeneralData({
    required BuildContext context,
    required String paramString,
    required String page,
  }) async {
    MatchedUsersResponseModel? matchedUsersResponseModel =
        await authenticationAPIRepository.getTopMatchedUsersDataRepo(
          context: context,
          paramString: "$paramString&cursor=$page",
        );

    if (matchedUsersResponseModel != null) {
      if (matchedUsersResponseModel.matches != null &&
          matchedUsersResponseModel.matches!.isNotEmpty) {
        matchedUserModelList.addAll(matchedUsersResponseModel.matches!);
        update();
        if ((matchedUsersResponseModel.hasMore != null &&
                matchedUsersResponseModel.hasMore!) &&
            (matchedUsersResponseModel.nextCursor != null &&
                matchedUsersResponseModel.nextCursor!.isNotEmpty)) {
          if (context.mounted) {
            Future.delayed(Duration(seconds: 5)).then((value) {
              if (context.mounted) {
                loadAndAddGeneralData(
                  context: context,
                  paramString: paramString,
                  page: matchedUsersResponseModel.nextCursor!,
                );
              }
            });
          }
        }
      }
    }
  }

  loadAndAddCosmicData({
    required BuildContext context,
    required String paramString,
    required String page,
  }) async {
    MatchedUsersResponseModel? matchedUsersResponseModel =
        await authenticationAPIRepository.getTopMatchedUsersDataRepo(
          context: context,
          paramString: "$paramString&cursor=$page",
        );

    if (matchedUsersResponseModel != null) {
      if (matchedUsersResponseModel.matches != null &&
          matchedUsersResponseModel.matches!.isNotEmpty) {
        matchedCosmicUserModelList.addAll(matchedUsersResponseModel.matches!);
        update();
        if ((matchedUsersResponseModel.hasMore != null &&
                matchedUsersResponseModel.hasMore!) &&
            (matchedUsersResponseModel.nextCursor != null &&
                matchedUsersResponseModel.nextCursor!.isNotEmpty)) {
          if (context.mounted) {
            Future.delayed(Duration(seconds: 5)).then((value) {
              if (context.mounted) {
                loadAndAddCosmicData(
                  context: context,
                  paramString: paramString,
                  page: matchedUsersResponseModel.nextCursor!,
                );
              }
            });
          }
        }
      }
    }
  }

  showComplimentBottomSheet({
    required BuildContext context,
    required String name,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return BottomSheetDecorationWidget(
          height: 430,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                child: Container(
                  width: 40,
                  height: 6,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(3),
                      ),
                    ),
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                height: 40,
                padding: const EdgeInsets.only(right: 16, left: 16, top: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(child: Container()),
                    NehoCustomGlassEffectButton2(
                      onTap: () {
                        Navigator.pop(navigatorContext);
                      },
                      imagePath: ImageConstants.closeIcon,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(ImageConstants.complimentDoneIcon),
                    Column(
                      children: [
                        CustomBaseTextWidget(
                          title:
                              "${AppConstants.youComplimentedTitleText.tr} $name",
                          fontFamily: FontConstant.archivoSemiBold,
                          titleColor: customColors.onBoardTitleColor,
                          fontSize: 24,
                          titleTextAlign: TextAlign.center,
                        ),
                        SizedBox(height: 4),
                        CustomBaseTextWidget(
                          title: AppConstants.youComplimentedDescText.tr,
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardTitleColor,
                          fontSize: 16,
                          titleTextAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: NehoCustomButton(
                  buttonText: AppConstants.gotItText.tr,
                  isPrimary: true,
                  onCustomButtonTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  refreshData({required BuildContext context}) {
    selectedIndex.value = 0;
    filterEnable.value = true;
    apiCallLoader.value = true;
    apiCosmicCallLoader.value = true;
    matchedUserModelList.clear();
    matchedCosmicUserModelList.clear();
    generalCurrentIndex.value = 0;
    cosmicCurrentIndex.value = 0;
    showWidget.value = false;
    showCosmicWidget.value = false;
    noData.value = false;
    noCosmicData.value = false;
    loadMainData(context: context, scoreType: "general");
    update();
  }
}
