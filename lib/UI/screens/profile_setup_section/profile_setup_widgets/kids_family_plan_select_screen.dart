import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class KidsFamilyPlanSelectScreen extends StatelessWidget {
  const KidsFamilyPlanSelectScreen({super.key});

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
                        title: AppConstants.kidsFamilyPlanTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.kidsFamilyPlanDescText.tr,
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
                              title: AppConstants.haveKidsTitleText.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                            SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List<Widget>.generate(
                                controller.haveKidsList.length,
                                (index) {
                                  String haveKidsOption = controller
                                      .haveKidsList
                                      .elementAt(index);
                                  return CustomInkWell(
                                    onTap: () {
                                      controller.selectedHaveKidsOption.value =
                                          haveKidsOption;
                                      controller
                                              .selectHaveKidsOptionError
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
                                                controller.selectedHaveKidsOption
                                                    .startsWith(haveKidsOption)
                                                ? customColors
                                                      .customTextFieldActiveBorderColor!
                                                : customColors
                                                      .customTextFieldBorderColor!,
                                          ),
                                        ),
                                        color:
                                            controller.selectedHaveKidsOption
                                                .startsWith(haveKidsOption)
                                            ? customColors
                                                  .customTextFieldActiveFilledColor!
                                            : customColors
                                                  .selectionInActiveColor!,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: CustomBaseTextWidget(
                                          title: haveKidsOption.tr,
                                          titleColor:
                                              controller.selectedHaveKidsOption
                                                  .startsWith(haveKidsOption)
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
                              visible: controller.selectHaveKidsOptionError.value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4.0,
                                ),
                                child: CustomBaseErrorTextWidget(
                                  title: AppConstants
                                      .pleaseSelectHaveKidsOptionText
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
                              title: AppConstants.kidsTitleText.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                            SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List<Widget>.generate(
                                controller.kidsList.length,
                                (index) {
                                  String kidsOption = controller
                                      .kidsList
                                      .elementAt(index);
                                  return CustomInkWell(
                                    onTap: () {
                                      controller.selectedKidsOption.value =
                                          kidsOption;
                                      controller.selectKidsOptionError.value =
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
                                                controller.selectedKidsOption
                                                    .startsWith(kidsOption)
                                                ? customColors
                                                      .customTextFieldActiveBorderColor!
                                                : customColors
                                                      .customTextFieldBorderColor!,
                                          ),
                                        ),
                                        color:
                                            controller.selectedKidsOption
                                                .startsWith(kidsOption)
                                            ? customColors
                                                  .customTextFieldActiveFilledColor!
                                            : customColors
                                                  .selectionInActiveColor!,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: CustomBaseTextWidget(
                                          title: kidsOption.tr,
                                          titleColor:
                                              controller.selectedKidsOption
                                                  .startsWith(kidsOption)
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
                              visible: controller.selectKidsOptionError.value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4.0,
                                ),
                                child: CustomBaseErrorTextWidget(
                                  title: AppConstants
                                      .pleaseSelectKidsOptionText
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
