import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:intl/intl.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/custom_widgets/bottom_sheet_decoration_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/partner_compatibility_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class EnterManualPartnerController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  EnterManualPartnerController({required this.authenticationAPIRepository});

  final GlobalKey<FormState> nameGenderFormKey = GlobalKey<FormState>();
  Rx<AutovalidateMode> nameGenderFormAutoValidateMode =
      AutovalidateMode.disabled.obs;
  Rx<TextEditingController> nameController = TextEditingController().obs;
  Rx<FocusNode> nameFocusNode = FocusNode().obs;
  RxList<GenderModel> genderModelList = <GenderModel>[].obs;
  RxInt selectedGenderIndex = 3.obs;
  RxBool showGenderError = false.obs;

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

  PartnerCompatibilityResponseModel? partnerCompatibilityResponseModel;
  Rx<PartnerCompatibilityResponseModel>
  afterAPIPartnerCompatibilityResponseModel =
      PartnerCompatibilityResponseModel().obs;

  RxBool callAPILoader = false.obs;

  @override
  void onInit() {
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
    update();
    super.onInit();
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
              Colors.white.withValues(alpha: 0.6),
              Colors.white.withValues(alpha: 0.4),
              Colors.white.withValues(alpha: 0.2),
            ],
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
                  ],
                ),
              ),
              Expanded(
                child: CupertinoTheme(
                  data: CupertinoThemeData(selectionHandleColor: Colors.green),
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
                  data: CupertinoThemeData(selectionHandleColor: Colors.green),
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

  callCosmicCompatibilityCompareAPICalling({
    required BuildContext context,
  }) async {
    callAPILoader.value = true;
    update();

    if (nameGenderFormKey.currentState!.validate()) {
      if (selectedGenderIndex.value < 3 &&
          selectedDate.value.isNotEmpty &&
          selectedTime.value.isNotEmpty &&
          placeController.value.text.isNotEmpty &&
          placeLat != null &&
          placeLong != null) {
        String? userDetail = await SharedPreferenceService.getUserDetail;
        if (userDetail != null) {
          if (context.mounted) {
            UserDataModel userDataModel = userDataModelFromJson(userDetail);
            Map<String, dynamic> manualCompatibilityRequest = {
              "current_user_id": "${userDataModel.id}",
              "matched_user_birth_data": {
                "name": nameController.value.text.trim(),
                "gender": genderModelList
                    .elementAt(selectedGenderIndex.value)
                    .genderText,
                "date_of_birth": selectedDate.value,
                "place_of_birth": placeController.value.text,
                "place_birth_latitude": placeLat,
                "place_birth_longitude": placeLong,
                "birth_time": selectedTime.value,
              },
            };
            log(
              "manualCompatibilityRequest : ${jsonEncode(manualCompatibilityRequest)}",
            );
            partnerCompatibilityResponseModel =
                await authenticationAPIRepository
                    .cosmicCompatibilityCompareRepo(
                      context: context,
                      cosmicCompatibilityCompareRequestModel:
                          manualCompatibilityRequest,
                    );
            if (partnerCompatibilityResponseModel != null) {
              afterAPIPartnerCompatibilityResponseModel.value =
                  partnerCompatibilityResponseModel!;
              log(
                " partnerCompatibilityResponseModel : ${partnerCompatibilityResponseModelToJson(afterAPIPartnerCompatibilityResponseModel.value)} ",
              );
              callAPILoader.value = false;
              update();

              Get.toNamed(
                RoutesConstants.cosmicCompatibilityManualScreen,
                arguments: afterAPIPartnerCompatibilityResponseModel.value,
              );
            } else {
              callAPILoader.value = false;
              update();
            }
          } else {
            callAPILoader.value = false;
            update();
          }
        } else {
          callAPILoader.value = false;
          update();
        }
      } else {
        if (selectedGenderIndex.value > 2) {
          showGenderError.value = true;
          update();
        }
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
      nameGenderFormAutoValidateMode.value = AutovalidateMode.onUserInteraction;
      update();
    }
  }
}
