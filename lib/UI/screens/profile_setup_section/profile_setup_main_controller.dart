import 'dart:convert';
import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/screens/profile_setup_section/custom_widgets/bottom_sheet_decoration_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/requests/complete_profile_request_model.dart';
import 'package:neho_app/infrastructure/models/responses/complete_profile_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/upload_file_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:dio/dio.dart' as dio_call;

class ProfileSetupMainController extends GetxController
    with GetTickerProviderStateMixin {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ProfileSetupMainController({required this.authenticationAPIRepository});

  ///MainPage Variable
  RxInt currentPageIndex = 0.obs;
  Rx<PageController> profileController = PageController().obs;
  late AnimationController rotateIconAnimationController;
  late Animation<double> rotationAnimation;
  RxBool fromSplash = false.obs;
  RxBool callAPILoader = false.obs;
  RxBool getPageIndexLoader = true.obs;
  RxBool isAgree = false.obs;

  CompleteProfileRequestModel completeProfileRequestModel =
      CompleteProfileRequestModel();

  CompleteProfileResponseModel? completeProfileResponseModel;
  Rx<CompleteProfileResponseModel> afterAPICompleteProfileResponseModel =
      CompleteProfileResponseModel().obs;

  ///CurrentIndex 0
  final GlobalKey<FormState> nameGenderFormKey = GlobalKey<FormState>();
  Rx<AutovalidateMode> nameGenderFormAutoValidateMode =
      AutovalidateMode.disabled.obs;
  Rx<TextEditingController> nameController = TextEditingController().obs;
  Rx<TextEditingController> userNameController = TextEditingController().obs;
  Rx<FocusNode> nameFocusNode = FocusNode().obs;
  Rx<FocusNode> userNameFocusNode = FocusNode().obs;
  RxList<GenderModel> genderModelList = <GenderModel>[].obs;
  RxInt selectedGenderIndex = 3.obs;
  RxBool showGenderError = false.obs;

  ///CurrentIndex 1
  final GlobalKey<FormState> birthDetailFormKey = GlobalKey<FormState>();
  Rx<AutovalidateMode> birthDetailFormAutoValidateMode =
      AutovalidateMode.disabled.obs;
  Rx<TextEditingController> placeController = TextEditingController().obs;
  Rx<FocusNode> placeFocusNode = FocusNode().obs;
  RxString selectedDate = "".obs;
  RxString selectedTime = "".obs;
  RxBool showDOBError = false.obs;
  RxBool showPlaceError = false.obs;
  RxBool showTOBError = false.obs;
  RxBool bottomSheetOpen = false.obs;
  double? placeLat;
  double? placeLong;

  ///CurrentIndex 2
  RxList<String> bringsToNehoModelList = <String>[].obs;
  RxString selectedBringsToNehoIndex = "".obs;
  RxBool showBringsToNehoError = false.obs;

  ///CurrentIndex 3
  RxList<String> likeToMeetModelList = <String>[].obs;
  RxList<String> selectedLikeToMeetIndex = <String>[].obs;
  RxBool showLikeToMeetError = false.obs;

  ///CurrentIndex 4
  RxDouble sliderValue = 12.0.obs;
  RxBool distanceToggle = false.obs;

  ///CurrentIndex 5
  RxList<String> hopingFindModelList = <String>[].obs;
  RxList<String> selectedHopingFindIndex = <String>[].obs;
  RxBool showHopingFindError = false.obs;

  ///CurrentIndex 6
  RxInt selectedHeight = 159.obs;

  ///CurrentIndex 7
  RxList<String> thingsLikeModelList = <String>[].obs;
  RxList<String> selectedThingsLikeIndex = <String>[].obs;
  RxBool showThingsLikeError = false.obs;
  RxList<String> oldThingsLikeModelList = <String>[].obs;
  Rx<TextEditingController> searchController = TextEditingController().obs;
  Rx<FocusNode> searchFocusNode = FocusNode().obs;

  ///CurrentIndex 8
  RxList<String> valuePersonModelList = <String>[].obs;
  RxList<String> selectedValuePersonIndex = <String>[].obs;
  RxBool showValuePersonError = false.obs;

  ///CurrentIndex 9
  RxList<String> drinkOptionList = <String>[].obs;
  RxString selectedDrinkOption = "".obs;
  RxBool selectDrinkOptionError = false.obs;

  RxList<String> smokeOptionList = <String>[].obs;
  RxString selectedSmokeOption = "".obs;
  RxBool selectSmokeOptionError = false.obs;

  RxList<String> workoutOptionList = <String>[].obs;
  RxString selectedWorkoutOption = "".obs;
  RxBool selectWorkoutOptionError = false.obs;

  RxList<String> starSignOptionList = <String>[].obs;
  RxString selectedStarSignOption = "".obs;
  RxBool selectStarSignOptionError = false.obs;

  ///CurrentIndex 10
  RxList<String> haveKidsList = <String>[].obs;
  RxString selectedHaveKidsOption = "".obs;
  RxBool selectHaveKidsOptionError = false.obs;

  RxList<String> kidsList = <String>[].obs;
  RxString selectedKidsOption = "".obs;
  RxBool selectKidsOptionError = false.obs;

  ///CurrentIndex 11
  RxList<String> imagePathList = <String>[].obs;
  RxInt pickedImageIndex = 5.obs;
  final ImagePicker imagePicker = ImagePicker();
  RxInt imageTipCurrentIndex = 0.obs;
  Rx<PageController> imageTipPageController = PageController().obs;
  RxBool photoUploading = false.obs;

  ///CurrentIndex 12
  RxList<String> openingMoveQuestionList = <String>[].obs;
  RxString openingMoveQuestionIndex = "".obs;
  RxBool showOpeningMoveQuestionError = false.obs;
  Rx<TextEditingController> ownMessageController = TextEditingController().obs;
  Rx<FocusNode> ownMessageFocusNode = FocusNode().obs;

  Map<String, dynamic>? checkUserNameResponse = <String, dynamic>{};
  RxMap<String, dynamic> afterAPICheckUserNameResponse =
      <String, dynamic>{}.obs;

  @override
  void onInit() {
    if (Get.arguments != null) {
      if (Get.arguments is bool) {
        fromSplash.value = Get.arguments;
        update();
      }
    }
    imageTipPageController.value = PageController(
      initialPage: imageTipCurrentIndex.value,
    );

    getCurrentPageIndex();

    rotateIconAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    rotationAnimation = Tween<double>(begin: 0 / 360, end: 45 / 360).animate(
      CurvedAnimation(
        parent: rotateIconAnimationController,
        curve: Curves.easeOut,
      ),
    );
    genderModelList.value = [
      GenderModel(
        imagePath: ImageConstants.maleIcon,
        genderText: AppConstants.maleText,
      ),
      GenderModel(
        imagePath: ImageConstants.femaleIcon,
        genderText: AppConstants.femaleText,
      ),
      GenderModel(
        imagePath: ImageConstants.nonBinaryIcon,
        genderText: AppConstants.nonBinaryText,
      ),
    ];

    bringsToNehoModelList.value = [
      AppConstants.checkCompatibilityPartnerText,
      AppConstants.findBestMatchText,
      AppConstants.clarityOnCosmicTimingText,
      AppConstants.otherText,
    ];

    likeToMeetModelList.value = [
      AppConstants.maleText,
      AppConstants.femaleText,
      AppConstants.nonBinaryText,
    ];

    hopingFindModelList.value = [
      AppConstants.longTermRelationshipText,
      AppConstants.lifePartnerText,
      AppConstants.funCasualDatesText,
      AppConstants.newFriendsText,
      AppConstants.stillFigureOutText,
    ];

    oldThingsLikeModelList.value = [
      AppConstants.harryPotter,
      AppConstants.ninetiesKid,
      AppConstants.soundCloud,
      AppConstants.spa,
      AppConstants.selfCare,
      AppConstants.dogs,
      AppConstants.wine,
      AppConstants.ginTonic,
      AppConstants.baking,
      AppConstants.camping,
      AppConstants.museumsGalleries,
      AppConstants.houseParties,
      AppConstants.watchingMovies,
      AppConstants.foodie,
      AppConstants.vegetarian,
      AppConstants.longDrives,
      AppConstants.socialMedia,
      AppConstants.dancing,
      AppConstants.hipHop,
      AppConstants.photography,
      AppConstants.exploreCity,
      AppConstants.socialDevelopment,
      AppConstants.tryingNewThings,
    ];
    thingsLikeModelList.value = oldThingsLikeModelList;

    valuePersonModelList.value = [
      AppConstants.ambition,
      AppConstants.confidence,
      AppConstants.playfulness,
      AppConstants.empathy,
      AppConstants.generosity,
      AppConstants.kindness,
      AppConstants.openness,
      AppConstants.optimism,
      AppConstants.sassiness,
      AppConstants.leadership,
      AppConstants.curiosity,
      AppConstants.gratitude,
      AppConstants.humility,
      AppConstants.loyalty,
      AppConstants.sarcasm,
      AppConstants.humour,
    ];
    drinkOptionList.value = [
      AppConstants.yesDrinkText,
      AppConstants.drinkSometimesText,
      AppConstants.rarelyDrinkText,
      AppConstants.noDrinkText,
    ];
    smokeOptionList.value = [
      AppConstants.smokeSometimeText,
      AppConstants.noSmokeText,
      AppConstants.yesSmokeText,
      AppConstants.tryingQuitText,
    ];
    workoutOptionList.value = [
      AppConstants.everydayText,
      AppConstants.oftenText,
      AppConstants.sometimesText,
      AppConstants.neverText,
    ];
    starSignOptionList.value = [
      AppConstants.ariesText,
      AppConstants.leoText,
      AppConstants.sagittariusText,
      AppConstants.taurusText,
      AppConstants.virgoText,
      AppConstants.capricornText,
      AppConstants.geminiText,
      AppConstants.libraText,
      AppConstants.aquariusText,
      AppConstants.cancerText,
      AppConstants.scorpioText,
      AppConstants.piscesText,
    ];

    haveKidsList.value = [
      AppConstants.haveKidsText,
      AppConstants.notHaveKidsText,
    ];

    kidsList.value = [
      AppConstants.notWantsKidsText,
      AppConstants.openToKidsText,
      AppConstants.wantKidsText,
      AppConstants.notSureText,
    ];

    imagePathList.value = ["", "", "", "", ""];

    openingMoveQuestionList.value = [
      AppConstants.firstQuestionText,
      AppConstants.secondQuestionText,
      AppConstants.thirdQuestionText,
      AppConstants.fourthQuestionText,
      AppConstants.fifthQuestionText,
      AppConstants.sixthQuestionText,
      AppConstants.seventhQuestionText,
      AppConstants.eighthQuestionText,
      AppConstants.ninthQuestionText,
      AppConstants.tenthQuestionText,
      AppConstants.eleventhQuestionText,
    ];

    update();
    nameFocusNode.value.addListener(() {
      log("nameFocusNode changed: ${nameFocusNode.value.hasFocus}");
      update();
    });
    userNameFocusNode.value.addListener(() {
      log("userNameFocusNode changed: ${userNameFocusNode.value.hasFocus}");
      update();
    });
    update();
    super.onInit();
  }

  Future<bool> callCheckUserNameAvailableAPICalling({
    required BuildContext context,
  }) async {
    callAPILoader.value = true;
    update();

    checkUserNameResponse = await authenticationAPIRepository
        .checkUserNameAvailableRepo(
          context: context,
          userName: userNameController.value.text,
        );

    if (checkUserNameResponse != null) {
      afterAPICheckUserNameResponse.value = checkUserNameResponse!;
      update();

      if (afterAPICheckUserNameResponse["available"] != null &&
          afterAPICheckUserNameResponse["available"]) {
        callAPILoader.value = false;
        update();
        return true;
      } else {
        callAPILoader.value = false;
        update();
        return false;
      }
    } else {
      return false;
    }
  }

  callUpdateProfileAPI({
    required BuildContext context,
    required Map<String, dynamic> compatibilityUpdateRequestModel,
    required int moveForwardBool,
  }) async {
    callAPILoader.value = true;
    update();

    log(
      "compatibilityUpdateRequestModel : ${jsonEncode(compatibilityUpdateRequestModel)}",
    );

    UserDataModel? userDataModel = await authenticationAPIRepository
        .updateProfileModelRepo(
          context: context,
          updateProfileRequestModel: jsonDecode(
            jsonEncode(compatibilityUpdateRequestModel),
          ),
        );

    if (userDataModel != null) {
      await SharedPreferenceService.saveProfileRequestDetail("");
      await SharedPreferenceService.saveUserDetail(
        userDataModelToJson(userDataModel),
      );

      callAPILoader.value = false;
      update();

      if (moveForwardBool == 0) {
        moveForward();
      } else if (moveForwardBool == 1) {
        Get.toNamed(RoutesConstants.checkCompatibilityPartnerScreen);
      } else if (moveForwardBool == 2) {
        Get.toNamed(RoutesConstants.accountCreateSuccessScreen);
      }
    } else {
      callAPILoader.value = false;
      update();
    }
  }

  onPreviousButtonTap() async {
    if (currentPageIndex.value < 1) {
      Get.back();
    } else {
      rotateIconAnimationController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500),
      );
      rotationAnimation =
          Tween<double>(
            begin: (currentPageIndex.value * 45) / 360,
            end: ((currentPageIndex.value - 1) * 45) / 360,
          ).animate(
            CurvedAnimation(
              parent: rotateIconAnimationController,
              curve: Curves.easeOut,
            ),
          );
      rotateIconAnimationController.forward();
      profileController.value.previousPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.ease,
      );
    }
  }

  onNextButtonTap({required BuildContext context}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    if (currentPageIndex.value < 13) {
      rotateIconAnimationController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500),
      );
      rotationAnimation =
          Tween<double>(
            begin: (currentPageIndex.value * 45) / 360,
            end: ((currentPageIndex.value + 1) * 45) / 360,
          ).animate(
            CurvedAnimation(
              parent: rotateIconAnimationController,
              curve: Curves.easeOut,
            ),
          );
      rotateIconAnimationController.forward();
    }

    String? storedUserDetail = await SharedPreferenceService.getUserDetail;
    UserDataModel userDataModel = userDataModelFromJson(storedUserDetail!);

    if (context.mounted) {
      if (currentPageIndex.value == 0) {
        if (nameGenderFormKey.currentState!.validate()) {
          if (selectedGenderIndex.value < 3) {
            if (userDataModel.howMuchProfileCompleted != null &&
                userDataModel.howMuchProfileCompleted! > 0) {
              if (userDataModel.name != nameController.value.text ||
                  userDataModel.username != userNameController.value.text ||
                  userDataModel.gender !=
                      genderModelList
                          .elementAt(selectedGenderIndex.value)
                          .genderText) {
                Map<String, dynamic> nameGenderRequest = {};

                if (userDataModel.name != nameController.value.text) {
                  nameGenderRequest.addAll({"name": nameController.value.text});
                }
                if (userDataModel.gender !=
                    genderModelList
                        .elementAt(selectedGenderIndex.value)
                        .genderText) {
                  nameGenderRequest.addAll({
                    "gender": genderModelList
                        .elementAt(selectedGenderIndex.value)
                        .genderText,
                  });
                }

                if (userDataModel.username != userNameController.value.text) {
                  bool checkUserNameAvailable =
                      await callCheckUserNameAvailableAPICalling(
                        context: context,
                      );
                  if (checkUserNameAvailable && context.mounted) {
                    nameGenderRequest.addAll({
                      "username": userNameController.value.text,
                    });
                  } else {
                    if (context.mounted) {
                      MethodConstants.showCustomToastNotification(
                        message: AppConstants.userNameAlreadyExistText.tr,
                        status: 1,
                        title: AppConstants.invalidText.tr,
                        toastColor: customColors.errorColor!,
                        context: context,
                      );
                    }
                  }
                }
                if (context.mounted) {
                  log("nameGenderRequest : ${jsonEncode(nameGenderRequest)}");
                  callUpdateProfileAPI(
                    context: context,
                    compatibilityUpdateRequestModel: nameGenderRequest,
                    moveForwardBool: 0,
                  );
                }
              } else {
                moveForward();
              }
            } else {
              bool checkUserNameAvailable =
                  await callCheckUserNameAvailableAPICalling(context: context);
              if (checkUserNameAvailable) {
                completeProfileRequestModel.name = nameController.value.text
                    .trim();
                completeProfileRequestModel.username = userNameController
                    .value
                    .text
                    .trim();
                completeProfileRequestModel.gender = genderModelList
                    .elementAt(selectedGenderIndex.value)
                    .genderText;
                moveForward();
              } else {
                if (context.mounted) {
                  MethodConstants.showCustomToastNotification(
                    message: AppConstants.userNameAlreadyExistText.tr,
                    status: 1,
                    title: AppConstants.invalidText.tr,
                    toastColor: customColors.errorColor!,
                    context: context,
                  );
                }
              }
            }
          } else {
            showGenderError.value = true;
            update();
          }
        } else {
          nameGenderFormAutoValidateMode.value =
              AutovalidateMode.onUserInteraction;
          update();
        }
      } else if (currentPageIndex.value == 1) {
        if (birthDetailFormKey.currentState!.validate()) {
          if (selectedDate.value.isNotEmpty &&
              selectedTime.value.isNotEmpty &&
              placeController.value.text.isNotEmpty &&
              placeLat != null &&
              placeLong != null) {
            if (userDataModel.howMuchProfileCompleted != null &&
                userDataModel.howMuchProfileCompleted! > 0) {
              if (userDataModel.dob != selectedDate.value ||
                  userDataModel.birthTime != selectedTime.value ||
                  userDataModel.placeOfBirth != placeController.value.text ||
                  userDataModel.placeBirthLatitude != placeLat ||
                  userDataModel.placeBirthLongitude != placeLong) {
                Map<String, dynamic> birthDateTimePlaceRequest = {};

                if (userDataModel.dob != selectedDate.value) {
                  birthDateTimePlaceRequest.addAll({"dob": selectedDate.value});
                }

                if (userDataModel.birthTime != selectedTime.value) {
                  birthDateTimePlaceRequest.addAll({
                    "birth_time": selectedTime.value,
                  });
                }

                if (userDataModel.placeOfBirth != placeController.value.text ||
                    userDataModel.placeBirthLatitude != placeLat ||
                    userDataModel.placeBirthLongitude != placeLong) {
                  birthDateTimePlaceRequest.addAll({
                    "place_of_birth": placeController.value.text,
                  });
                  birthDateTimePlaceRequest.addAll({
                    "place_birth_latitude": placeLat,
                  });
                  birthDateTimePlaceRequest.addAll({
                    "place_birth_longitude": placeLong,
                  });
                }

                if (context.mounted) {
                  log(
                    "birthDateTimePlaceRequest : ${jsonEncode(birthDateTimePlaceRequest)}",
                  );
                  callUpdateProfileAPI(
                    context: context,
                    compatibilityUpdateRequestModel: birthDateTimePlaceRequest,
                    moveForwardBool: 0,
                  );
                }
              } else {
                moveForward();
              }
            } else {
              completeProfileRequestModel.birthTime = selectedTime.value;
              completeProfileRequestModel.dob = selectedDate.value;
              completeProfileRequestModel.placeOfBirth =
                  placeController.value.text;
              completeProfileRequestModel.placeBirthLatitude = placeLat;
              completeProfileRequestModel.placeBirthLongitude = placeLong;
              moveForward();
            }
          } else {
            if (placeController.value.text.isEmpty ||
                placeLat == null ||
                placeLong == null) {
              showPlaceError.value = true;
              update();
            }
            if (selectedDate.value.isEmpty) {
              showDOBError.value = true;
              update();
            }
            if (selectedDate.value.isEmpty) {
              showTOBError.value = true;
              update();
            }
          }
        } else {
          birthDetailFormAutoValidateMode.value =
              AutovalidateMode.onUserInteraction;
          update();
        }
      } else if (currentPageIndex.value == 2) {
        if (selectedBringsToNehoIndex.value.isNotEmpty) {
          if (userDataModel.howMuchProfileCompleted != null &&
              userDataModel.howMuchProfileCompleted! > 0) {
            if (userDataModel.reasonForJoining !=
                selectedBringsToNehoIndex.value) {
              callUpdateProfileAPI(
                context: context,
                compatibilityUpdateRequestModel: {
                  "reason_for_joining": selectedBringsToNehoIndex.value,
                },
                moveForwardBool:
                    selectedBringsToNehoIndex.value !=
                    AppConstants.checkCompatibilityPartnerText ? 0 : 1,
              );
            } else {
              moveForward();
            }
          } else {
            if (selectedBringsToNehoIndex.value ==
                AppConstants.checkCompatibilityPartnerText) {
              completeProfileRequestModel.reasonForJoining =
                  selectedBringsToNehoIndex.value;

              CompatibilityUpdateRequestModel compatibilityUpdateRequestModel =
                  CompatibilityUpdateRequestModel(
                    name: nameController.value.text,
                    username: userNameController.value.text,
                    gender: genderModelList
                        .elementAt(selectedGenderIndex.value)
                        .genderText,
                    placeOfBirth: placeController.value.text,
                    placeBirthLatitude: placeLat,
                    placeBirthLongitude: placeLong,
                    dob: selectedDate.value,
                    birthTime: selectedTime.value,
                    reasonForJoining: selectedBringsToNehoIndex.value,
                  );

              log(
                "compatibilityUpdateRequestModel : ${compatibilityUpdateRequestModelToJson(compatibilityUpdateRequestModel)}",
              );

              callUpdateProfileAPI(
                context: context,
                compatibilityUpdateRequestModel: jsonDecode(
                  compatibilityUpdateRequestModelToJson(
                    compatibilityUpdateRequestModel,
                  ),
                ),
                moveForwardBool: 1,
              );
            } else {
              completeProfileRequestModel.reasonForJoining =
                  selectedBringsToNehoIndex.value;
              moveForward();
            }
          }
        } else {
          showBringsToNehoError.value = true;
          update();
        }
      } else if (currentPageIndex.value == 3) {
        if (selectedLikeToMeetIndex.isNotEmpty) {
          if (userDataModel.howMuchProfileCompleted != null &&
              userDataModel.howMuchProfileCompleted! > 0) {
            if (MethodConstants.getBoolForListToCheck(
              userDataModel.preferredMeetingGender!,
              selectedLikeToMeetIndex,
            )) {
              moveForward();
            } else {
              callUpdateProfileAPI(
                context: context,
                compatibilityUpdateRequestModel: {
                  "preferred_meeting_gender": selectedLikeToMeetIndex,
                },
                moveForwardBool: 0,
              );
            }
          } else {
            completeProfileRequestModel.preferredMeetingGender =
                selectedLikeToMeetIndex;
            moveForward();
          }
        } else {
          showLikeToMeetError.value = true;
          update();
        }
      } else if (currentPageIndex.value == 4) {
        if (userDataModel.howMuchProfileCompleted != null &&
            userDataModel.howMuchProfileCompleted! > 0) {
          if (userDataModel.distanceAnywhere != distanceToggle.value ||
              userDataModel.preferredDistanceKm != sliderValue.value.toInt()) {
            Map<String, dynamic> distanceRequest = {};

            if (userDataModel.distanceAnywhere != distanceToggle.value) {
              distanceRequest.addAll({
                "distance_anywhere": distanceToggle.value,
              });
            }

            if (userDataModel.preferredDistanceKm !=
                sliderValue.value.toInt()) {
              distanceRequest.addAll({
                "preferred_distance_km": sliderValue.value.toInt(),
              });
            }

            if (context.mounted) {
              callUpdateProfileAPI(
                context: context,
                compatibilityUpdateRequestModel: distanceRequest,
                moveForwardBool: 0,
              );
            }
          } else {
            moveForward();
          }
        } else {
          completeProfileRequestModel.distanceAnywhere = distanceToggle.value;
          completeProfileRequestModel.preferredDistanceKm = sliderValue.value
              .toInt();
          moveForward();
        }
      } else if (currentPageIndex.value == 5) {
        if (selectedHopingFindIndex.isNotEmpty) {
          if (userDataModel.howMuchProfileCompleted != null &&
              userDataModel.howMuchProfileCompleted! > 0) {
            if (MethodConstants.getBoolForListToCheck(
              userDataModel.relationshipGoal!,
              selectedHopingFindIndex,
            )) {
              moveForward();
            } else {
              callUpdateProfileAPI(
                context: context,
                compatibilityUpdateRequestModel: {
                  "relationship_goal": selectedHopingFindIndex,
                },
                moveForwardBool: 0,
              );
            }
          } else {
            completeProfileRequestModel.relationshipGoal =
                selectedHopingFindIndex;
            moveForward();
          }
        } else {
          showHopingFindError.value = true;
          update();
        }
      } else if (currentPageIndex.value == 6) {
        if (userDataModel.howMuchProfileCompleted != null &&
            userDataModel.howMuchProfileCompleted! > 0) {
          if (userDataModel.height != null &&
              int.parse(
                    userDataModel.height!.isNotEmpty
                        ? userDataModel.height!
                        : "0",
                  ) !=
                  selectedHeight.value) {
            callUpdateProfileAPI(
              context: context,
              compatibilityUpdateRequestModel: {
                "height": selectedHeight.value.toString(),
              },
              moveForwardBool: 0,
            );
          } else {
            moveForward();
          }
        } else {
          completeProfileRequestModel.height = selectedHeight.value.toString();
          moveForward();
        }
      } else if (currentPageIndex.value == 7) {
        if (userDataModel.howMuchProfileCompleted != null &&
            userDataModel.howMuchProfileCompleted! > 0) {
          if (MethodConstants.getBoolForListToCheck(
            userDataModel.interests!,
            selectedThingsLikeIndex,
          )) {
            moveForward();
          } else {
            callUpdateProfileAPI(
              context: context,
              compatibilityUpdateRequestModel: {
                "interests": selectedThingsLikeIndex,
              },
              moveForwardBool: 0,
            );
          }
        } else {
          completeProfileRequestModel.interests = selectedThingsLikeIndex;
          moveForward();
        }
      } else if (currentPageIndex.value == 8) {
        if (userDataModel.howMuchProfileCompleted != null &&
            userDataModel.howMuchProfileCompleted! > 0) {
          if (MethodConstants.getBoolForListToCheck(
            userDataModel.valuesInPerson!,
            selectedValuePersonIndex,
          )) {
            moveForward();
          } else {
            callUpdateProfileAPI(
              context: context,
              compatibilityUpdateRequestModel: {
                "values_in_person": selectedValuePersonIndex,
              },
              moveForwardBool: 0,
            );
          }
        } else {
          completeProfileRequestModel.valuesInPerson = selectedValuePersonIndex;
          moveForward();
        }
      } else if (currentPageIndex.value == 9) {
        if (selectedDrinkOption.value.isNotEmpty &&
            selectedSmokeOption.value.isNotEmpty &&
            selectedWorkoutOption.value.isNotEmpty &&
            selectedStarSignOption.value.isNotEmpty) {
          if (userDataModel.howMuchProfileCompleted != null &&
              userDataModel.howMuchProfileCompleted! > 0) {
            if (userDataModel.lifestyle != null &&
                (userDataModel.lifestyle!.drinking !=
                        selectedDrinkOption.value ||
                    userDataModel.lifestyle!.smoking !=
                        selectedSmokeOption.value ||
                    userDataModel.lifestyle!.workout !=
                        selectedWorkoutOption.value ||
                    userDataModel.lifestyle!.starSign !=
                        selectedStarSignOption.value)) {
              callUpdateProfileAPI(
                context: context,
                compatibilityUpdateRequestModel: {
                  "lifestyle": {
                    "drinking": selectedDrinkOption.value,
                    "smoking": selectedSmokeOption.value,
                    "workout": selectedWorkoutOption.value,
                    "star_sign": selectedStarSignOption.value,
                  },
                },
                moveForwardBool: 0,
              );
            } else {
              moveForward();
            }
          } else {
            completeProfileRequestModel.lifestyle = LifestyleRequestModel(
              drinking: selectedDrinkOption.value,
              smoking: selectedSmokeOption.value,
              workout: selectedWorkoutOption.value,
              starSign: selectedStarSignOption.value,
            );
            moveForward();
          }
        } else {
          if (selectedDrinkOption.value.isEmpty) {
            selectDrinkOptionError.value = true;
            update();
          }
          if (selectedSmokeOption.value.isEmpty) {
            selectSmokeOptionError.value = true;
            update();
          }
          if (selectedWorkoutOption.value.isEmpty) {
            selectWorkoutOptionError.value = true;
            update();
          }
          if (selectedStarSignOption.value.isEmpty) {
            selectStarSignOptionError.value = true;
            update();
          }
        }
      } else if (currentPageIndex.value == 10) {
        if (selectedHaveKidsOption.value.isNotEmpty &&
            selectedKidsOption.value.isNotEmpty) {
          if (userDataModel.howMuchProfileCompleted != null &&
              userDataModel.howMuchProfileCompleted! > 0) {
            if (userDataModel.family != null &&
                (userDataModel.family!.haveKids !=
                        selectedHaveKidsOption.value ||
                    userDataModel.family!.wantKids !=
                        selectedKidsOption.value)) {
              callUpdateProfileAPI(
                context: context,
                compatibilityUpdateRequestModel: {
                  "family": {
                    "have_kids": selectedHaveKidsOption.value,
                    "want_kids": selectedKidsOption.value,
                  },
                },
                moveForwardBool: 0,
              );
            } else {
              moveForward();
            }
          } else {
            completeProfileRequestModel.family = FamilyRequestModel(
              haveKids: selectedHaveKidsOption.value,
              wantKids: selectedKidsOption.value,
            );
            moveForward();
          }
        } else {
          if (selectedHaveKidsOption.value.isEmpty) {
            selectHaveKidsOptionError.value = true;
            update();
          }
          if (selectedKidsOption.value.isEmpty) {
            selectKidsOptionError.value = true;
            update();
          }
        }
      } else if (currentPageIndex.value == 11) {

        if(userDataModel.howMuchProfileCompleted != null && userDataModel.howMuchProfileCompleted! > 0) {
          if (MethodConstants.getBoolForListToCheck(
            userDataModel.photosUrl!,
            imagePathList,
          )) {
            moveForward();
          } else {
            callUpdateProfileAPI(
              context: context,
              compatibilityUpdateRequestModel: {
                "photos_url": imagePathList,
              },
              moveForwardBool: 0,
            );
          }
        } else {
          completeProfileRequestModel.photosUrl = imagePathList;
          update();
          moveForward();
        }
      } else if (currentPageIndex.value == 12) {
        if (openingMoveQuestionIndex.isNotEmpty ||
            ownMessageController.value.text.isNotEmpty) {

          if(userDataModel.howMuchProfileCompleted != null && userDataModel.howMuchProfileCompleted! > 0) {

            if(ownMessageController.value.text.isNotEmpty) {
              if(userDataModel.preferredOpening != ownMessageController.value.text) {
                callUpdateProfileAPI(context: context, compatibilityUpdateRequestModel: {
                  "preferred_opening": ownMessageController.value.text,
                }, moveForwardBool: 0,);
              } else {
                moveForward();
              }
            } else {
              if(userDataModel.preferredOpening != openingMoveQuestionIndex.value) {
                callUpdateProfileAPI(context: context, compatibilityUpdateRequestModel: {
                  "preferred_opening": openingMoveQuestionIndex.value,
                }, moveForwardBool: 0,);
              } else {
                moveForward();
              }
            }
          } else {
            if (ownMessageController.value.text.isNotEmpty) {
              completeProfileRequestModel.preferredOpening =
                  ownMessageController.value.text;
            } else {
              completeProfileRequestModel.preferredOpening =
                  openingMoveQuestionIndex.value;
            }
            update();
            moveForward();
          }
        } else {
          showOpeningMoveQuestionError.value = true;
          update();
        }
      } else if (currentPageIndex.value == 13) {
        if(userDataModel.howMuchProfileCompleted != null && userDataModel.howMuchProfileCompleted! > 0) {
          callUpdateProfileAPI(context: context, compatibilityUpdateRequestModel: {
            "profile_completed": true,
          }, moveForwardBool: 2,);
        } else {
          callCompleteProfileAPI(context: context);
        }

      } else {
        moveForward();
      }
      log(
        "completeProfileRequestModel : ${completeProfileRequestModelToJson(completeProfileRequestModel)}",
      );
      await SharedPreferenceService.saveProfileRequestDetail(
        completeProfileRequestModelToJson(completeProfileRequestModel),
      );
    }
  }

  moveForward() {
    profileController.value.nextPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.ease,
    );
  }

  showCupertinoDatePicker(BuildContext context) async {
    DateTime? selected;

    final result = await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return GlassContainer(
          height: 420,
          width: MediaQuery.of(context).size.width,
          gradient: LinearGradient(
            colors: [
              customColors.brandColor!.withValues(alpha: 0.6),
              customColors.brandColor!.withValues(alpha: 0.4),
              customColors.brandColor!.withValues(alpha: 0.2),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderGradient: LinearGradient(
            colors: [
              customColors.brandColor!.withValues(alpha: 0.4),
              customColors.brandColor!.withValues(alpha: 0.2),
              Colors.transparent,
              customColors.brandColor!.withValues(alpha: 0.4),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0, 0.5, 0.6, 1.0],
          ),
          blur: 10.0,
          borderWidth: 1,
          shadowColor: Colors.transparent,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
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
                height: 64,
                padding: const EdgeInsets.only(
                  right: 16,
                  left: 16,
                  bottom: 16,
                  top: 4,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomBaseTextWidget(
                        title: AppConstants.selectBirthDateText.tr,
                        fontFamily: FontConstant.archivoMedium,
                        fontSize: 18,
                        titleColor: customColors.onBoardTitleColor,
                      ),
                    ),
                    NehoCustomGlassEffectButton(
                      onTap: () {
                        bottomSheetOpen.value = false;
                        update();
                        Navigator.pop(context, selected);
                      },
                      imagePath: ImageConstants.closeIcon,
                    ),
                    /*GestureDetector(
                      onTap: () {
                        Navigator.pop(context, selected);
                      },
                      child: SvgPicture.asset(
                        ImageConstants.closeIcon,
                        colorFilter: ColorFilter.mode(
                          customColors.onBoardTitleColor!,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),*/
                  ],
                ),
              ),
              Expanded(
                child: CupertinoTheme(
                  data: CupertinoThemeData(selectionHandleColor: Colors.green,
        textTheme: CupertinoTextThemeData(
        dateTimePickerTextStyle: TextStyle(color: customColors.onBoardTitleColor,fontSize: 16),
        )),
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    maximumDate: DateTime(
                      DateTime.now().year - 19,
                      DateTime.now().month,
                      DateTime.now().day,
                    ),
                    minimumDate: DateTime(
                      DateTime.now().year - 75,
                      DateTime.now().month,
                      DateTime.now().day,
                    ),
                    initialDateTime: selectedDate.value.isNotEmpty
                        ? DateFormat("yyyy-MM-dd").parse(selectedDate.value)
                        : DateTime(
                            DateTime.now().year - 19,
                            DateTime.now().month,
                            DateTime.now().day,
                          ),
                    itemExtent: 48,
                    onDateTimeChanged: (value) {
                      selected = value;
                    },
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                child: NehoCustomButton(
                  buttonText: AppConstants.nextText.tr,
                  isPrimary: true,
                  onCustomButtonTap: () {
                    if (selected != null) {
                      selectedDate.value = DateFormat(
                        "yyyy-MM-dd",
                      ).format(selected!);
                      update();
                    } else {
                      if (selectedDate.value.isNotEmpty) {
                        selectedDate.value = DateFormat("yyyy-MM-dd").format(
                          DateFormat("yyyy-MM-dd").parse(selectedDate.value),
                        );
                        update();
                      } else {
                        selectedDate.value = DateFormat("yyyy-MM-dd").format(
                          DateTime(
                            DateTime.now().year - 19,
                            DateTime.now().month,
                            DateTime.now().day,
                          ),
                        );
                        update();
                      }
                    }
                    showDOBError.value = false;
                    bottomSheetOpen.value = false;
                    update();
                    update();

                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (result == null) {
      log("Outside tap dismiss");
      bottomSheetOpen.value = false;
      update();
    }
  }

  showCupertinoTimePicker(BuildContext context) async {
    DateTime selected = DateTime.now();
    final result = await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return BottomSheetDecorationWidget(
          height: 420,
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
                height: 64,
                padding: const EdgeInsets.only(
                  right: 16,
                  left: 16,
                  bottom: 16,
                  top: 4,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomBaseTextWidget(
                        title: AppConstants.selectBirthTimeText.tr,
                        fontFamily: FontConstant.archivoMedium,
                        fontSize: 18,
                        titleColor: customColors.onBoardTitleColor,
                      ),
                    ),
                    NehoCustomGlassEffectButton(
                      onTap: () {
                        bottomSheetOpen.value = false;
                        update();
                        Navigator.pop(context, selected);
                      },
                      imagePath: ImageConstants.closeIcon,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: CupertinoTheme(
                  data: CupertinoThemeData(selectionHandleColor: Colors.green,textTheme: CupertinoTextThemeData(
                    dateTimePickerTextStyle: TextStyle(color: customColors.onBoardTitleColor),
                  )
                  ),
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.time,

                    initialDateTime: selectedTime.isNotEmpty
                        ? DateFormat("hh:mm a").parse(selectedTime.value)
                        : DateTime.now(),
                    itemExtent: 48,
                    onDateTimeChanged: (value) {
                      selected = value;
                    },
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                child: NehoCustomButton(
                  buttonText: AppConstants.nextText.tr,
                  isPrimary: true,
                  onCustomButtonTap: () {
                    selectedTime.value = DateFormat("hh:mm a").format(selected);
                    showTOBError.value = false;
                    bottomSheetOpen.value = false;
                    update();
                    Navigator.of(context).pop(selected);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (result == null) {
      log("Outside tap dismiss");
      bottomSheetOpen.value = false;
      update();
    }
  }

  showAddPhotoBottomSheet({required BuildContext context}) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return BottomSheetDecorationWidget(
          height: 250,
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
                height: 64,
                padding: const EdgeInsets.only(
                  right: 16,
                  left: 16,
                  bottom: 16,
                  top: 4,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomBaseTextWidget(
                        title: AppConstants.addPhotosText.tr,
                        fontFamily: FontConstant.archivoMedium,
                        fontSize: 18,
                        titleColor: customColors.onBoardTitleColor,
                      ),
                    ),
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
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomInkWell(
                        onTap: () async {
                          Navigator.pop(navigatorContext);
                          XFile? pickedFile = await imagePicker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (pickedFile != null) {
                            if (context.mounted) {
                              final croppedFile = await ImageCropper()
                                  .cropImage(
                                    sourcePath: pickedFile.path,
                                    compressFormat: ImageCompressFormat.png,
                                    compressQuality: 70,
                                    uiSettings: [
                                      AndroidUiSettings(
                                        toolbarTitle: 'Crop Image',
                                        toolbarColor: customColors.brandColor,
                                        toolbarWidgetColor:
                                            customColors.onBoardTitleColor,
                                        initAspectRatio:
                                            CropAspectRatioPreset.square,
                                        lockAspectRatio: false,
                                        aspectRatioPresets: [
                                          CropAspectRatioPreset.original,
                                          CropAspectRatioPreset.square,
                                          CropAspectRatioPreset.ratio4x3,
                                          CropAspectRatioPresetCustom(),
                                        ],
                                      ),
                                      IOSUiSettings(
                                        title: 'Crop Image',
                                        aspectRatioPresets: [
                                          CropAspectRatioPreset.original,
                                          CropAspectRatioPreset.square,
                                          CropAspectRatioPreset.ratio4x3,
                                          CropAspectRatioPresetCustom(),
                                        ],
                                      ),
                                    ],
                                  );
                              if (croppedFile != null) {
                                if (context.mounted) {
                                  imagePathList.replaceRange(
                                    pickedImageIndex.value,
                                    pickedImageIndex.value + 1,
                                    [croppedFile.path],
                                  );
                                  update();
                                  if (context.mounted) {
                                    String? publicUrl =
                                        await processAnalysisResult(
                                          croppedFile.path,
                                          context,
                                        );
                                    if (publicUrl != null &&
                                        publicUrl.isNotEmpty) {
                                      imagePathList.replaceRange(
                                        pickedImageIndex.value,
                                        pickedImageIndex.value + 1,
                                        [publicUrl],
                                      );
                                      update();
                                      log("imagePathList : $imagePathList");
                                    }
                                  }
                                }
                              }
                            }
                          } else {
                            log("please pick again");
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Container(
                            width: double.infinity,
                            height: 56,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              color: customColors.toggleColor,
                            ),
                            child: Center(
                              child: CustomBaseTextWidget(
                                title: AppConstants.uploadPhotoText.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoMedium,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                      CustomInkWell(
                        onTap: () async {
                          Navigator.pop(navigatorContext);
                          XFile? pickedFile = await imagePicker.pickImage(
                            source: ImageSource.camera,
                          );
                          if (pickedFile != null) {
                            if (context.mounted) {
                              final croppedFile = await ImageCropper()
                                  .cropImage(
                                    sourcePath: pickedFile.path,
                                    compressFormat: ImageCompressFormat.png,
                                    compressQuality: 70,
                                    uiSettings: [
                                      AndroidUiSettings(
                                        toolbarTitle: 'Crop Image',
                                        toolbarColor: customColors.brandColor,
                                        toolbarWidgetColor:
                                            customColors.onBoardTitleColor,
                                        initAspectRatio:
                                            CropAspectRatioPreset.square,
                                        lockAspectRatio: false,
                                        aspectRatioPresets: [
                                          CropAspectRatioPreset.original,
                                          CropAspectRatioPreset.square,
                                          CropAspectRatioPreset.ratio4x3,
                                          CropAspectRatioPresetCustom(),
                                        ],
                                      ),
                                      IOSUiSettings(
                                        title: 'Crop Image',
                                        aspectRatioPresets: [
                                          CropAspectRatioPreset.original,
                                          CropAspectRatioPreset.square,
                                          CropAspectRatioPreset.ratio4x3,
                                          CropAspectRatioPresetCustom(),
                                        ],
                                      ),
                                    ],
                                  );
                              if (croppedFile != null) {
                                if (context.mounted) {
                                  imagePathList.replaceRange(
                                    pickedImageIndex.value,
                                    pickedImageIndex.value + 1,
                                    [croppedFile.path],
                                  );
                                  update();
                                  if (context.mounted) {
                                    String? publicUrl =
                                        await processAnalysisResult(
                                          croppedFile.path,
                                          context,
                                        );
                                    if (publicUrl != null &&
                                        publicUrl.isNotEmpty) {
                                      imagePathList.replaceRange(
                                        pickedImageIndex.value,
                                        pickedImageIndex.value + 1,
                                        [publicUrl],
                                      );
                                      update();
                                      log("imagePathList : $imagePathList");
                                    }
                                  }
                                }
                              }
                            }
                          } else {
                            log("please pick again");
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Container(
                            width: double.infinity,
                            height: 56,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              color: customColors.toggleColor,
                            ),
                            child: Center(
                              child: CustomBaseTextWidget(
                                title: AppConstants.takePhotoText.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoMedium,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  showAddPhotoTipsBottomSheet({required BuildContext context}) async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (navigatorContext) {
        return GetBuilder<ProfileSetupMainController>(
          init: ProfileSetupMainController(
            authenticationAPIRepository: Get.find(),
          ),
          builder: (ProfileSetupMainController controller) {
            return BottomSheetDecorationWidget(
              height: 480,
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
                    height: 320,
                    padding: const EdgeInsets.symmetric(
                      vertical: 4.0,
                      horizontal: 16,
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 272,
                          child: PageView(
                            onPageChanged: (pageNo) {
                              controller.imageTipCurrentIndex.value = pageNo;
                              controller.update();
                            },
                            controller: controller.imageTipPageController.value,
                            children: [
                              tipImageWidget(
                                context: context,
                                imagePath: ImageConstants.tipImage1,
                                title: AppConstants.tip1TitleText.tr,
                                desc: AppConstants.tip1DescText.tr,
                              ),
                              tipImageWidget(
                                context: context,
                                imagePath: ImageConstants.tipImage2,
                                title: AppConstants.tip2TitleText.tr,
                                desc: AppConstants.tip2DescText.tr,
                              ),
                              tipImageWidget(
                                context: context,
                                imagePath: ImageConstants.tipImage3,
                                title: AppConstants.tip3TitleText.tr,
                                desc: AppConstants.tip3DescText.tr,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              indicatorContainer(index: 0, context: context),
                              indicatorContainer(index: 1, context: context),
                              indicatorContainer(index: 2, context: context),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        NehoCustomButton(
                          buttonText: controller.imageTipCurrentIndex.value == 2
                              ? AppConstants.gotItText.tr
                              : AppConstants.continueText.tr,
                          isPrimary: true,
                          onCustomButtonTap: () {
                            if (controller.imageTipCurrentIndex.value != 2) {
                              controller.imageTipPageController.value.nextPage(
                                duration: Duration(milliseconds: 500),
                                curve: Curves.easeIn,
                              );
                            } else {
                              Navigator.pop(navigatorContext);
                            }
                          },
                        ),
                        SizedBox(height: 12),
                        NehoCustomButton(
                          buttonText: controller.imageTipCurrentIndex.value == 2
                              ? AppConstants.throughTipsAgainText.tr
                              : AppConstants.closeText.tr,
                          secondary: true,
                          onCustomButtonTap: () {
                            if (controller.imageTipCurrentIndex.value < 2) {
                              Navigator.pop(navigatorContext);
                            } else {
                              controller.imageTipPageController.value
                                  .jumpToPage(0);
                              controller.imageTipCurrentIndex.value = 0;
                              controller.update();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  getCurrentPageIndex() async {
    String? storedUserDetail = await SharedPreferenceService.getUserDetail;
    if (storedUserDetail != null && storedUserDetail.isNotEmpty) {
      UserDataModel userDataModel = userDataModelFromJson(storedUserDetail);
      if (userDataModel.howMuchProfileCompleted != null &&
          userDataModel.howMuchProfileCompleted! > 0) {
        if ((userDataModel.name == null || userDataModel.name!.isEmpty) ||
            (userDataModel.username == null ||
                userDataModel.username!.isEmpty) ||
            (userDataModel.gender == null || userDataModel.gender!.isEmpty)) {
          currentPageIndex.value = 0;
          getPageIndexLoader.value = false;
          update();
        } else if ((userDataModel.birthTime == null ||
                userDataModel.birthTime!.isEmpty) ||
            (userDataModel.dob == null || userDataModel.dob!.isEmpty) ||
            (userDataModel.placeOfBirth == null ||
                userDataModel.placeOfBirth!.isEmpty)) {
          currentPageIndex.value = 1;
          getPageIndexLoader.value = false;
          update();
        } else if ((userDataModel.reasonForJoining == null ||
            userDataModel.reasonForJoining!.isEmpty)) {
          currentPageIndex.value = 2;
          getPageIndexLoader.value = false;
          update();
        } else if ((userDataModel.preferredMeetingGender == null ||
            userDataModel.preferredMeetingGender!.isEmpty)) {
          currentPageIndex.value = 3;
          getPageIndexLoader.value = false;
          update();
        } else if ((!(userDataModel.distanceAnywhere!) &&
            !(userDataModel.preferredDistanceKm! > 0))) {
          currentPageIndex.value = 4;
          getPageIndexLoader.value = false;
          update();
        } else if ((userDataModel.relationshipGoal == null ||
            userDataModel.relationshipGoal!.isEmpty)) {
          currentPageIndex.value = 5;
          getPageIndexLoader.value = false;
          update();
        } else if (userDataModel.height == null ||
            userDataModel.height!.isEmpty) {
          currentPageIndex.value = 6;
          getPageIndexLoader.value = false;
          update();
        } else if ((userDataModel.interests == null ||
            userDataModel.interests!.isEmpty)) {
          currentPageIndex.value = 7;
          getPageIndexLoader.value = false;
          update();
        } else if ((userDataModel.valuesInPerson == null ||
            userDataModel.valuesInPerson!.isEmpty)) {
          currentPageIndex.value = 8;
          getPageIndexLoader.value = false;
          update();
        } else if (userDataModel.lifestyle == null ||
            (userDataModel.lifestyle != null &&
                (userDataModel.lifestyle!.drinking == null ||
                    userDataModel.lifestyle!.starSign == null ||
                    userDataModel.lifestyle!.workout == null ||
                    userDataModel.lifestyle!.smoking == null))) {
          currentPageIndex.value = 9;
          getPageIndexLoader.value = false;
          update();
        } else if (userDataModel.family == null ||
            (userDataModel.family != null &&
                (userDataModel.family!.haveKids == null ||
                    userDataModel.family!.wantKids == null))) {
          currentPageIndex.value = 10;
          getPageIndexLoader.value = false;
          update();
        } else if ((userDataModel.photosUrl == null) ||
            userDataModel.photosUrl!.isEmpty) {
          currentPageIndex.value = 11;
          getPageIndexLoader.value = false;
          update();
        } else if ((userDataModel.preferredOpening == null) ||
            userDataModel.preferredOpening!.isEmpty) {
          currentPageIndex.value = 12;
          getPageIndexLoader.value = false;
          update();
        } else {
          currentPageIndex.value = 13;
          getPageIndexLoader.value = false;
          update();
        }

        profileController.value = PageController(
          initialPage: currentPageIndex.value,
        );
        update();
        updateValues(updateFromUserData: true);
      } else {
        String? getStoredProfileRequest =
            await SharedPreferenceService.getProfileRequestDetail;

        if (getStoredProfileRequest != null &&
            getStoredProfileRequest.isNotEmpty) {
          log("getStoredProfileRequest : $getStoredProfileRequest");
          completeProfileRequestModel = completeProfileRequestModelFromJson(
            getStoredProfileRequest,
          );
          log(
            "completeProfileRequestModel stored : ${completeProfileRequestModelToJson(completeProfileRequestModel)}",
          );

          if ((completeProfileRequestModel.name == null ||
                  completeProfileRequestModel.name!.isEmpty) ||
              (completeProfileRequestModel.username == null ||
                  completeProfileRequestModel.username!.isEmpty) ||
              (completeProfileRequestModel.gender == null ||
                  completeProfileRequestModel.gender!.isEmpty)) {
            currentPageIndex.value = 0;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.birthTime == null ||
                  completeProfileRequestModel.birthTime!.isEmpty) ||
              (completeProfileRequestModel.dob == null ||
                  completeProfileRequestModel.dob!.isEmpty) ||
              (completeProfileRequestModel.placeOfBirth == null ||
                  completeProfileRequestModel.placeOfBirth!.isEmpty)) {
            currentPageIndex.value = 1;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.reasonForJoining == null ||
              completeProfileRequestModel.reasonForJoining!.isEmpty)) {
            currentPageIndex.value = 2;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.preferredMeetingGender ==
                  null ||
              completeProfileRequestModel.preferredMeetingGender!.isEmpty)) {
            currentPageIndex.value = 3;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.distanceAnywhere == null ||
              completeProfileRequestModel.preferredDistanceKm == null)) {
            currentPageIndex.value = 4;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.relationshipGoal == null ||
              completeProfileRequestModel.relationshipGoal!.isEmpty)) {
            currentPageIndex.value = 5;
            getPageIndexLoader.value = false;
            update();
          } else if (completeProfileRequestModel.height == null) {
            currentPageIndex.value = 6;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.interests == null ||
              completeProfileRequestModel.interests!.isEmpty)) {
            currentPageIndex.value = 7;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.valuesInPerson == null ||
              completeProfileRequestModel.valuesInPerson!.isEmpty)) {
            currentPageIndex.value = 8;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.lifestyle == null)) {
            currentPageIndex.value = 9;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.family == null)) {
            currentPageIndex.value = 10;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.photosUrl == null) ||
              completeProfileRequestModel.photosUrl!.isEmpty) {
            currentPageIndex.value = 11;
            getPageIndexLoader.value = false;
            update();
          } else if ((completeProfileRequestModel.preferredOpening == null) ||
              completeProfileRequestModel.preferredOpening!.isEmpty) {
            currentPageIndex.value = 12;
            getPageIndexLoader.value = false;
            update();
          } else {
            currentPageIndex.value = 13;
            getPageIndexLoader.value = false;
            update();
          }
        } else {
          currentPageIndex.value = 0;
          getPageIndexLoader.value = false;
          update();
        }
        profileController.value = PageController(
          initialPage: currentPageIndex.value,
        );
        update();
        updateValues(updateFromUserData: false);
      }
    } else {
      String? getStoredProfileRequest =
          await SharedPreferenceService.getProfileRequestDetail;

      if (getStoredProfileRequest != null &&
          getStoredProfileRequest.isNotEmpty) {
        log("getStoredProfileRequest : $getStoredProfileRequest");
        completeProfileRequestModel = completeProfileRequestModelFromJson(
          getStoredProfileRequest,
        );
        log(
          "completeProfileRequestModel stored : ${completeProfileRequestModelToJson(completeProfileRequestModel)}",
        );

        if ((completeProfileRequestModel.name == null ||
                completeProfileRequestModel.name!.isEmpty) ||
            (completeProfileRequestModel.username == null ||
                completeProfileRequestModel.username!.isEmpty) ||
            (completeProfileRequestModel.gender == null ||
                completeProfileRequestModel.gender!.isEmpty)) {
          currentPageIndex.value = 0;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.birthTime == null ||
                completeProfileRequestModel.birthTime!.isEmpty) ||
            (completeProfileRequestModel.dob == null ||
                completeProfileRequestModel.dob!.isEmpty) ||
            (completeProfileRequestModel.placeOfBirth == null ||
                completeProfileRequestModel.placeOfBirth!.isEmpty)) {
          currentPageIndex.value = 1;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.reasonForJoining == null ||
            completeProfileRequestModel.reasonForJoining!.isEmpty)) {
          currentPageIndex.value = 2;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.preferredMeetingGender ==
                null ||
            completeProfileRequestModel.preferredMeetingGender!.isEmpty)) {
          currentPageIndex.value = 3;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.distanceAnywhere == null ||
            completeProfileRequestModel.preferredDistanceKm == null)) {
          currentPageIndex.value = 4;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.relationshipGoal == null ||
            completeProfileRequestModel.relationshipGoal!.isEmpty)) {
          currentPageIndex.value = 5;
          getPageIndexLoader.value = false;
          update();
        } else if (completeProfileRequestModel.height == null) {
          currentPageIndex.value = 6;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.interests == null ||
            completeProfileRequestModel.interests!.isEmpty)) {
          currentPageIndex.value = 7;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.valuesInPerson == null ||
            completeProfileRequestModel.valuesInPerson!.isEmpty)) {
          currentPageIndex.value = 8;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.lifestyle == null)) {
          currentPageIndex.value = 9;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.family == null)) {
          currentPageIndex.value = 10;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.photosUrl == null) ||
            completeProfileRequestModel.photosUrl!.isEmpty) {
          currentPageIndex.value = 11;
          getPageIndexLoader.value = false;
          update();
        } else if ((completeProfileRequestModel.preferredOpening == null) ||
            completeProfileRequestModel.preferredOpening!.isEmpty) {
          currentPageIndex.value = 12;
          getPageIndexLoader.value = false;
          update();
        } else {
          currentPageIndex.value = 13;
          getPageIndexLoader.value = false;
          update();
        }
      } else {
        currentPageIndex.value = 0;
        getPageIndexLoader.value = false;
        update();
      }
      profileController.value = PageController(
        initialPage: currentPageIndex.value,
      );
      update();
      updateValues(updateFromUserData: false);
    }
  }

  Widget tipImageWidget({
    required BuildContext context,
    required String imagePath,
    required String title,
    required String desc,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 160,
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
            ),
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(height: 16),
        Column(
          children: [
            CustomBaseTextWidget(
              title: title,
              titleColor: customColors.onBoardTitleColor,
              fontSize: 24,
              fontFamily: FontConstant.archivoSemiBold,
            ),
            SizedBox(height: 4),
            CustomBaseTextWidget(
              title: desc,
              titleColor: customColors.onBoardTitleColor,
              fontSize: 16,
              fontFamily: FontConstant.archivoRegular,
              titleTextAlign: TextAlign.center,
            ),
          ],
        ),
      ],
    );
  }

  updateValues({required bool updateFromUserData}) async {
    if (updateFromUserData) {
      String? storedUserDataModel = await SharedPreferenceService.getUserDetail;
      UserDataModel userDataModel = userDataModelFromJson(storedUserDataModel!);
      if (currentPageIndex.value > 0) {
        nameController.value.text = userDataModel.name!;
        userNameController.value.text = userDataModel.username!;
        selectedGenderIndex.value = genderModelList.indexWhere(
          (element) => element.genderText == userDataModel.gender!,
        );
        update();
      }
      if (currentPageIndex.value > 1) {
        selectedDate.value = userDataModel.dob!;
        selectedTime.value = userDataModel.birthTime!;
        placeController.value.text = userDataModel.placeOfBirth!;
        placeLat = userDataModel.placeBirthLatitude;
        placeLong = userDataModel.placeBirthLongitude;
        update();
      }
      if (currentPageIndex.value > 2) {
        selectedBringsToNehoIndex.value = userDataModel.reasonForJoining!;
        update();
      }
      if (currentPageIndex.value > 3) {
        selectedLikeToMeetIndex.value = userDataModel.preferredMeetingGender!;
        update();
      }
      if (currentPageIndex.value > 4) {
        distanceToggle.value = userDataModel.distanceAnywhere!;
        sliderValue.value = userDataModel.preferredDistanceKm!.toDouble();
        update();
      }
      if (currentPageIndex.value > 5) {
        selectedHopingFindIndex.value = userDataModel.relationshipGoal!;
        update();
      }
      if (currentPageIndex.value > 6) {
        selectedHeight.value = int.parse(
          userDataModel.height != null && userDataModel.height!.isNotEmpty
              ? userDataModel.height!
              : '0',
        );
        update();
      }
      if (currentPageIndex.value > 7) {
        selectedThingsLikeIndex.value = userDataModel.interests!;
        update();
      }
      if (currentPageIndex.value > 8) {
        selectedValuePersonIndex.value = userDataModel.valuesInPerson!;
        update();
      }
      if (currentPageIndex.value > 9) {
        selectedDrinkOption.value = userDataModel.lifestyle!.drinking!;
        selectedSmokeOption.value = userDataModel.lifestyle!.smoking!;
        selectedWorkoutOption.value = userDataModel.lifestyle!.workout!;
        selectedStarSignOption.value = userDataModel.lifestyle!.starSign!;
        update();
      }
      if (currentPageIndex.value > 10) {
        selectedHaveKidsOption.value = userDataModel.family!.haveKids!;
        selectedKidsOption.value = userDataModel.family!.wantKids!;
        update();
      }
      if (currentPageIndex.value > 11) {
        imagePathList.value = userDataModel.photosUrl!;
        update();
      }
      if (currentPageIndex.value > 12) {
        openingMoveQuestionIndex.value = userDataModel.preferredOpening!;
        if (!(openingMoveQuestionList.contains(
          openingMoveQuestionIndex.value,
        ))) {
          ownMessageController.value.text = openingMoveQuestionIndex.value;
        }
        update();
      }
    } else {
      if (currentPageIndex.value > 0) {
        nameController.value.text = completeProfileRequestModel.name!;
        userNameController.value.text = completeProfileRequestModel.username!;
        selectedGenderIndex.value = genderModelList.indexWhere(
          (element) =>
              element.genderText == completeProfileRequestModel.gender!,
        );
        update();
      }
      if (currentPageIndex.value > 1) {
        selectedDate.value = completeProfileRequestModel.dob!;
        selectedTime.value = completeProfileRequestModel.birthTime!;
        placeController.value.text = completeProfileRequestModel.placeOfBirth!;
        placeLat = completeProfileRequestModel.placeBirthLatitude;
        placeLong = completeProfileRequestModel.placeBirthLongitude;
        update();
      }
      if (currentPageIndex.value > 2) {
        selectedBringsToNehoIndex.value =
            completeProfileRequestModel.reasonForJoining!;
        update();
      }
      if (currentPageIndex.value > 3) {
        selectedLikeToMeetIndex.value =
            completeProfileRequestModel.preferredMeetingGender!;
        update();
      }
      if (currentPageIndex.value > 4) {
        distanceToggle.value = completeProfileRequestModel.distanceAnywhere!;
        sliderValue.value = completeProfileRequestModel.preferredDistanceKm!
            .toDouble();
        update();
      }
      if (currentPageIndex.value > 5) {
        selectedHopingFindIndex.value =
            completeProfileRequestModel.relationshipGoal!;
        update();
      }
      if (currentPageIndex.value > 6) {
        selectedHeight.value = int.parse(completeProfileRequestModel.height!);
        update();
      }
      if (currentPageIndex.value > 7) {
        selectedThingsLikeIndex.value = completeProfileRequestModel.interests!;
        update();
      }
      if (currentPageIndex.value > 8) {
        selectedValuePersonIndex.value =
            completeProfileRequestModel.valuesInPerson!;
        update();
      }
      if (currentPageIndex.value > 9) {
        selectedDrinkOption.value =
            completeProfileRequestModel.lifestyle!.drinking!;
        selectedSmokeOption.value =
            completeProfileRequestModel.lifestyle!.smoking!;
        selectedWorkoutOption.value =
            completeProfileRequestModel.lifestyle!.workout!;
        selectedStarSignOption.value =
            completeProfileRequestModel.lifestyle!.starSign!;
        update();
      }
      if (currentPageIndex.value > 10) {
        selectedHaveKidsOption.value =
            completeProfileRequestModel.family!.haveKids!;
        selectedKidsOption.value =
            completeProfileRequestModel.family!.wantKids!;
        update();
      }
      if (currentPageIndex.value > 11) {
        imagePathList.value = completeProfileRequestModel.photosUrl!;
        update();
      }
      if (currentPageIndex.value > 12) {
        openingMoveQuestionIndex.value =
            completeProfileRequestModel.preferredOpening!;
        if (!(openingMoveQuestionList.contains(
          openingMoveQuestionIndex.value,
        ))) {
          ownMessageController.value.text = openingMoveQuestionIndex.value;
        }
        update();
      }
    }
  }

  Future<String?> processAnalysisResult(
    String imagePath,
    BuildContext context,
  ) async {
    photoUploading.value = true;
    update();

    log("imagePath : $imagePath");
    final dio_call.Dio dio = dio_call.Dio(
      dio_call.BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 90),
        sendTimeout: const Duration(seconds: 90),
      ),
    );

    try {
      final file = await dio_call.MultipartFile.fromFile(
        imagePath,
        filename: imagePath.split("/").last,
      );
      String accessToken = await SharedPreferenceService.getAuthToken;

      final formData = dio_call.FormData.fromMap({'file': file});

      final response = await dio.post(
        '${APIConstant.baseUrl}files/upload-file',
        data: formData,
        options: dio_call.Options(
          headers: {
            'Content-Type': 'multipart/form-data',
            "Authorization": "Bearer $accessToken",
          },
        ),
        onSendProgress: (sent, total) {
          log('Uploading: ${(sent / total * 100).toStringAsFixed(0)}%');
        },
      );

      log("response statusCode : ${response.statusCode}");

      if (response.statusCode == 200) {
        log("response data string : ${response.data.toString()}");

        UploadFileResponseModel uploadFileResponseModel =
            uploadFileResponseModelFromJson(jsonEncode(response.data));

        if (uploadFileResponseModel.publicUrl != null &&
            uploadFileResponseModel.publicUrl!.isNotEmpty) {
          photoUploading.value = false;
          update();
          return uploadFileResponseModel.publicUrl;
        } else {
          photoUploading.value = false;
          update();
          return null;
        }
      } else {
        if (context.mounted) {
          photoUploading.value = false;
          update();
          MethodConstants.showCustomToastNotification(
            context: context,
            message: AppConstants.failedUploadText.tr,
            status: 1,
            title: AppConstants.uploadPhotoText.tr,
            toastColor: Theme.of(
              context,
            ).extension<MyCustomColors>()!.errorColor!,
          );
        }
        return null;
      }
    } on dio_call.DioException catch (e) {
      photoUploading.value = false;
      update();
      if (e.type == dio_call.DioExceptionType.badResponse) {
        log("here 401");
        if (context.mounted) {
          log("here 401 2");
          bool? refreshDone = await authenticationAPIRepository
              .refreshTokenRepo(context: context);
          if (refreshDone == true) {
            if (context.mounted) {
              return processAnalysisResult(imagePath, context);
            }
          }
        }
      } else if (e.type == dio_call.DioExceptionType.connectionTimeout ||
          e.type == dio_call.DioExceptionType.receiveTimeout ||
          e.type == dio_call.DioExceptionType.sendTimeout) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            context: context,
            message: AppConstants.timeoutErrorText.tr,
            status: 1,
            title: AppConstants.uploadPhotoText.tr,
            toastColor: Theme.of(
              context,
            ).extension<MyCustomColors>()!.errorColor!,
          );
        }
      } else {
        photoUploading.value = false;
        update();
        log('Error: ${e.message}');
      }
      return null;
    } catch (e) {
      photoUploading.value = false;
      update();
      log('Unexpected error: $e');
      return null;
    } finally {
      update();
    }
  }

  callCompleteProfileAPI({required BuildContext context}) async {
    callAPILoader.value = true;
    update();

    completeProfileResponseModel = await authenticationAPIRepository
        .completeProfileModelRepo(
          context: context,
          completeProfileRequestModel: completeProfileRequestModel,
        );
    if (completeProfileResponseModel != null) {
      afterAPICompleteProfileResponseModel.value =
          completeProfileResponseModel!;
      if (afterAPICompleteProfileResponseModel.value.profileCompleted != null &&
          afterAPICompleteProfileResponseModel.value.profileCompleted!) {
        await SharedPreferenceService.saveProfileRequestDetail("");

        if (afterAPICompleteProfileResponseModel.value.user != null) {
          await SharedPreferenceService.saveUserDetail(
            userDataModelToJson(
              afterAPICompleteProfileResponseModel.value.user!,
            ),
          );
        }
        Get.offAllNamed(RoutesConstants.accountCreateSuccessScreen);
      }
    }
  }

  Widget indicatorContainer({
    required int index,
    required BuildContext context,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: imageTipCurrentIndex.value == index
              ? customColors.onBoardTitleColor
              : customColors.onBoardDescColor,
        ),
      ),
    );
  }
}

class CropAspectRatioPresetCustom implements CropAspectRatioPresetData {
  @override
  (int, int)? get data => (2, 3);

  @override
  String get name => '2x3 (customized)';
}

class GenderModel {
  final String imagePath;
  final String genderText;

  GenderModel({required this.imagePath, required this.genderText});
}
