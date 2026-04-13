import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/screens/apply_filter_section/filter_smoking_section/filter_smoking_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class FilterSmokingScreen extends GetView<FilterSmokingController> {
  const FilterSmokingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FilterSmokingController>(
      init: FilterSmokingController(authenticationAPIRepository: Get.find()),
      builder: (FilterSmokingController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark),
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.brandColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: MediaQuery.of(context).padding.top),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 72,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      NehoCustomGlassEffectButton(
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomBaseTextWidget(
                    title: AppConstants.smokingTitleText.tr,
                    fontSize: 32,
                    titleColor: customColors.onBoardTitleColor,
                    fontFamily: FontConstant.archivoBold,
                  ),
                ),
                Visibility(
                  visible: controller.showWorkoutError.value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4.0,
                      horizontal: 16,
                    ),
                    child: CustomBaseErrorTextWidget(
                      title: AppConstants.pleaseSelectOptionText.tr,
                    ),
                  ),
                ),
                Expanded(
                  child: controller.apiLoader.value
                      ? Center(child: CircularProgressIndicator())
                      : SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: List<Widget>.generate(
                        controller.smokingOptionList.length,
                            (index) {
                          String likeToMeetModel = controller
                              .smokingOptionList
                              .elementAt(index);

                          return CustomInkWell(
                            onTap: () {

                              controller.selectedSmokingOption.value = likeToMeetModel;
                              controller.update();
                            },
                            child: Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 8),
                              height: 56,
                              decoration: ShapeDecoration(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.all(
                                    Radius.circular(16.0),
                                  ),
                                  side: BorderSide(
                                    color:
                                    controller.selectedSmokingOption.value == likeToMeetModel
                                        ? customColors
                                        .customTextFieldActiveBorderColor!
                                        : customColors
                                        .customTextFieldBorderColor!,
                                  ),
                                ),
                                color:
                                controller.selectedSmokingOption.value == likeToMeetModel
                                    ? customColors
                                    .customTextFieldActiveFilledColor!
                                    : customColors
                                    .selectionInActiveColor!,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: CustomBaseTextWidget(
                                        title: likeToMeetModel.tr,
                                        titleColor:
                                        controller.selectedSmokingOption.value == likeToMeetModel
                                            ? customColors
                                            .onBoardTitleColor
                                            : customColors
                                            .onBoardDescColor,
                                        fontSize: 16,
                                        fontFamily:
                                        FontConstant.archivoRegular,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color:
                                          controller.selectedSmokingOption.value == likeToMeetModel
                                              ? customColors.onBoardTitleColor!
                                              : customColors
                                              .customTextFieldBorderColor!,
                                          width:
                                          controller.selectedSmokingOption.value == likeToMeetModel
                                              ? 6.0
                                              : 1,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: NehoCustomButton(
                    buttonText: AppConstants.saveChanges.tr,
                    isPrimary: true,
                    onCustomButtonTap:  () async {

                      if(controller.selectedSmokingOption.value == AppConstants.selectedText) {
                        controller.showWorkoutError.value = true;
                      } else {
                        AppConstants.advanceFilterRequestModel.smoking = controller.selectedSmokingOption.value;
                        Get.back(result: "updated");
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
