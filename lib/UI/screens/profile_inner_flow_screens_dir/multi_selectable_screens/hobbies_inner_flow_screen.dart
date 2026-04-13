import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../../infrastructure/commons/constants/font_constant.dart';
import '../../../common_widgets/common_inkwell_button.dart';
import '../../../common_widgets/neho_custom_button.dart';
import '../../../commons/text_widgets/base/custom_base_text_widget.dart';
import 'multi_selectable_inner_flow_screens__controller.dart';

class HobbiesInnerFlowScreen extends GetView<MultiSelectableInnerFLowScreensController> {
  const HobbiesInnerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MultiSelectableInnerFLowScreensController>(
      init: Get.find<MultiSelectableInnerFLowScreensController>(),
      builder: (MultiSelectableInnerFLowScreensController controller) {
        final width = MediaQuery
            .of(context)
            .size
            .width;
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Material(
          color: customColors.brandColor,

          child: Container(
            height: MediaQuery
                .of(context)
                .size
                .height,
            width: MediaQuery
                .of(context)
                .size
                .width,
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
                Container(height: MediaQuery
                    .of(context)
                    .padding
                    .top),
                Container(
                  alignment: Alignment.centerLeft,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  height: 72,
                  child: NehoCustomGlassEffectButton(
                    onTap: () {
                      Get.back();
                    },
                    imagePath: ImageConstants.backIcon,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: SizedBox(
                      width: width,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 8),
                          CustomBaseTextWidget(
                            title: AppConstants.hobbies.tr,
                            fontSize: 32,
                            fontFamily: FontConstant.archivoBold,
                            titleColor: customColors.onBoardTitleColor,
                            height: 1.25,
                          ),

                          CustomBaseTextWidget(
                            title: AppConstants.hobbiesDescription.tr,
                            fontSize: 18,
                            fontFamily: FontConstant.archivoRegular,
                            titleColor: customColors.onBoardDescColor,
                            height: 1.25,
                          ),
                          SizedBox(height: 8),
                          controller.showHobbiesError.value ? SizedBox() : SizedBox(height: 25),
                          Visibility(
                            visible: controller.showHobbiesError.value,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: CustomBaseErrorTextWidget(title: AppConstants.pleaseSelectFiveOptionText.tr),
                            ),
                          ),
                          CustomBaseTextWidget(
                            title: "${AppConstants.mySelections.tr} : ${controller.selectedHobbiesIndex.length}/10",
                            titleColor: customColors.onBoardTitleColor,
                            fontSize: 14,
                            fontFamily: FontConstant.archivoMedium,
                          ),

                          SizedBox(height: 16),
                          controller.hobbiesLoader.value?Center(heightFactor: 20,child: SizedBox(height: 24,width: 24,child: CircularProgressIndicator(color: customColors.purpuleColor,),),):Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List<Widget>.generate(controller.thingsLikeModelList.length, (index) {
                              String? thingsLikeModel = controller.thingsLikeModelList.elementAt(index);
                              return CustomInkWell(
                                onTap: () {
                                  if (controller.selectedHobbiesIndex.contains(thingsLikeModel)) {
                                    controller.selectedHobbiesIndex.remove(thingsLikeModel);
                                  } else {
                                    if (controller.selectedHobbiesIndex.length == 10) {
                                      return;
                                    }
                                    controller.selectedHobbiesIndex.add(thingsLikeModel);
                                  }
                                  if (controller.selectedHobbiesIndex.isNotEmpty) {
                                    controller.showHobbiesError.value = false;
                                    controller.update();
                                  } else {
                                    controller.showHobbiesError.value = true;
                                    controller.update();
                                  }
                                },
                                child: Container(
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.all(Radius.circular(8)),
                                      side: BorderSide(
                                        color: controller.selectedHobbiesIndex.contains(thingsLikeModel)
                                            ? customColors.customTextFieldActiveBorderColor!
                                            : customColors.customTextFieldBorderColor!,
                                      ),
                                    ),
                                    color: controller.selectedHobbiesIndex.contains(thingsLikeModel)
                                        ? customColors.customTextFieldActiveFilledColor!
                                        : customColors.selectionInActiveColor!,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                                    child: CustomBaseTextWidget(
                                      title: thingsLikeModel.tr,
                                      titleColor: controller.selectedHobbiesIndex.contains(thingsLikeModel)
                                          ? customColors.onBoardTitleColor
                                          : controller.selectedHobbiesIndex.length != 10 ? customColors.onBoardTitleColor
                                          : customColors.onBoardDescColor,
                                      fontSize: 16,
                                      fontFamily: FontConstant.archivoMedium,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Obx(() {
                  return SafeArea(
                    top: false,
                    child: controller.selectedHobbiesIndex.length < 5 ? Container(height: 56,
                      width: double.infinity,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: customColors.customTextFieldBorderColor),
                      child: CustomBaseTextWidget(
                        title: "0${controller.selectedHobbiesIndex.length}/05 ${AppConstants.selectedText.tr}",
                        fontSize: 16,
                        fontFamily: FontConstant.archivoMedium,
                        titleColor: customColors.onBoardDescColor,
                      ),)
                        .paddingSymmetric(
                        vertical: 16) :
                    Obx(() {
                      return NehoCustomButton(
                        buttonText: AppConstants.saveChanges.tr,
                        loading: controller.updateProfileLoader.value,
                        onCustomButtonTap: () {
                          controller.callUpdateProfileAPI(context: context, updateProfileRequestModel: {"interests":controller.selectedHobbiesIndex});

                        },
                        isPrimary: true,
                      );
                    }).paddingSymmetric(vertical: 16),
                  );
                }),
              ],
            ).paddingSymmetric(horizontal: 16),
          ),
        );
      },
    );
  }
}
