import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class LifestyleHabitsSelectScreen extends StatelessWidget {
  const LifestyleHabitsSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileSetupMainController>(
      init: ProfileSetupMainController(authenticationAPIRepository: Get.find()),
      builder: (ProfileSetupMainController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomBaseTextWidget(
                        title: AppConstants.lifestyleHabitsTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.lifestyleHabitsDescText.tr,
                        fontSize: 18,
                        fontFamily: FontConstant.archivoRegular,
                        titleColor: customColors.onBoardDescColor,
                        height: 1.25,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.drinkingTitleText.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                            SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List<Widget>.generate(
                                controller.drinkOptionList.length,
                                (index) {
                                  String drinkOption = controller
                                      .drinkOptionList
                                      .elementAt(index);
                                  return CustomInkWell(
                                    onTap: () {
                                      controller.selectedDrinkOption.value =
                                          drinkOption;
                                      controller.selectDrinkOptionError.value =
                                          false;
                                      controller.update();
                                    },
                                    child: Container(
                                      height: 56,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.all(
                                                Radius.circular(8.0),
                                              ),
                                          side: BorderSide(
                                            color:
                                                controller.selectedDrinkOption
                                                    .startsWith(drinkOption)
                                                ? customColors
                                                      .customTextFieldActiveBorderColor!
                                                : customColors
                                                      .customTextFieldBorderColor!,
                                          ),
                                        ),
                                        color:
                                            controller.selectedDrinkOption
                                                .startsWith(drinkOption)
                                            ? customColors
                                                  .customTextFieldActiveFilledColor!
                                            : customColors
                                                  .selectionInActiveColor!,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: CustomBaseTextWidget(
                                          title: drinkOption.tr,
                                          titleColor:
                                              controller.selectedDrinkOption
                                                  .startsWith(drinkOption)
                                              ? customColors.onBoardTitleColor
                                              : customColors.onBoardDescColor,
                                          fontSize: 16,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Visibility(
                              visible: controller.selectDrinkOptionError.value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4.0,
                                ),
                                child: CustomBaseErrorTextWidget(
                                  title: AppConstants
                                      .pleaseSelectDrinkingOptionText
                                      .tr,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.smokingTitleText.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                            SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List<Widget>.generate(
                                controller.smokeOptionList.length,
                                (index) {
                                  String smokeOption = controller
                                      .smokeOptionList
                                      .elementAt(index);
                                  return CustomInkWell(
                                    onTap: () {
                                      controller.selectedSmokeOption.value =
                                          smokeOption;
                                      controller.selectSmokeOptionError.value =
                                          false;
                                      controller.update();
                                    },
                                    child: Container(
                                      height: 56,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.all(
                                                Radius.circular(8.0),
                                              ),
                                          side: BorderSide(
                                            color:
                                                controller.selectedSmokeOption
                                                    .startsWith(smokeOption)
                                                ? customColors
                                                      .customTextFieldActiveBorderColor!
                                                : customColors
                                                      .customTextFieldBorderColor!,
                                          ),
                                        ),
                                        color:
                                            controller.selectedSmokeOption
                                                .startsWith(smokeOption)
                                            ? customColors
                                                  .customTextFieldActiveFilledColor!
                                            : customColors
                                                  .selectionInActiveColor!,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: CustomBaseTextWidget(
                                          title: smokeOption.tr,
                                          titleColor:
                                              controller.selectedSmokeOption
                                                  .startsWith(smokeOption)
                                              ? customColors.onBoardTitleColor
                                              : customColors.onBoardDescColor,
                                          fontSize: 16,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Visibility(
                              visible: controller.selectSmokeOptionError.value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4.0,
                                ),
                                child: CustomBaseErrorTextWidget(
                                  title: AppConstants
                                      .pleaseSelectSmokingOptionText
                                      .tr,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.workoutTitleText.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                            SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List<Widget>.generate(
                                controller.workoutOptionList.length,
                                (index) {
                                  String workoutOption = controller
                                      .workoutOptionList
                                      .elementAt(index);
                                  return CustomInkWell(
                                    onTap: () {
                                      controller.selectedWorkoutOption.value =
                                          workoutOption;
                                      controller
                                              .selectWorkoutOptionError
                                              .value =
                                          false;
                                      controller.update();
                                    },
                                    child: Container(
                                      height: 56,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.all(
                                                Radius.circular(8.0),
                                              ),
                                          side: BorderSide(
                                            color:
                                                controller.selectedWorkoutOption
                                                    .startsWith(workoutOption)
                                                ? customColors
                                                      .customTextFieldActiveBorderColor!
                                                : customColors
                                                      .customTextFieldBorderColor!,
                                          ),
                                        ),
                                        color:
                                            controller.selectedWorkoutOption
                                                .startsWith(workoutOption)
                                            ? customColors
                                                  .customTextFieldActiveFilledColor!
                                            : customColors
                                                  .selectionInActiveColor!,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: CustomBaseTextWidget(
                                          title: workoutOption.tr,
                                          titleColor:
                                              controller.selectedWorkoutOption
                                                  .startsWith(workoutOption)
                                              ? customColors.onBoardTitleColor
                                              : customColors.onBoardDescColor,
                                          fontSize: 16,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Visibility(
                              visible:
                                  controller.selectWorkoutOptionError.value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4.0,
                                ),
                                child: CustomBaseErrorTextWidget(
                                  title: AppConstants
                                      .pleaseSelectWorkoutOptionText
                                      .tr,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.starSignTitleText.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                            SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List<Widget>.generate(
                                controller.starSignOptionList.length,
                                (index) {
                                  String starSignOption = controller
                                      .starSignOptionList
                                      .elementAt(index);
                                  return CustomInkWell(
                                    onTap: () {
                                      controller.selectedStarSignOption.value =
                                          starSignOption;
                                      controller
                                              .selectStarSignOptionError
                                              .value =
                                          false;
                                      controller.update();
                                    },
                                    child: Container(
                                      height: 56,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.all(
                                                Radius.circular(8.0),
                                              ),
                                          side: BorderSide(
                                            color:
                                                controller
                                                    .selectedStarSignOption
                                                    .startsWith(starSignOption)
                                                ? customColors
                                                      .customTextFieldActiveBorderColor!
                                                : customColors
                                                      .customTextFieldBorderColor!,
                                          ),
                                        ),
                                        color:
                                            controller.selectedStarSignOption
                                                .startsWith(starSignOption)
                                            ? customColors
                                                  .customTextFieldActiveFilledColor!
                                            : customColors
                                                  .selectionInActiveColor!,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: CustomBaseTextWidget(
                                          title: starSignOption.tr,
                                          titleColor:
                                              controller.selectedStarSignOption
                                                  .startsWith(starSignOption)
                                              ? customColors.onBoardTitleColor
                                              : customColors.onBoardDescColor,
                                          fontSize: 16,
                                          fontFamily:
                                              FontConstant.archivoRegular,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Visibility(
                              visible:
                                  controller.selectStarSignOptionError.value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4.0,
                                ),
                                child: CustomBaseErrorTextWidget(
                                  title: AppConstants
                                      .pleaseSelectStarSignOptionText
                                      .tr,
                                ),
                              ),
                            ),
                          ],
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
}
