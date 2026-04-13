import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../../infrastructure/commons/constants/font_constant.dart';

import '../../../common_widgets/neho_custom_button.dart';
import '../../../common_widgets/neho_custom_text_form_field.dart';
import '../../../commons/text_widgets/base/custom_base_text_widget.dart';
import '../profile_inner_common_widgets.dart';
import 'writable_inner_flow_screens_controller.dart';

class OpeningMoveInnerFlowScreen extends GetView<WritableInnerFLowScreensController> {
  const OpeningMoveInnerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WritableInnerFLowScreensController>(
      init: Get.find<WritableInnerFLowScreensController>(),
      builder: (WritableInnerFLowScreensController controller) {

        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          child: Material(
            color: customColors.brandColor,

            child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(color: customColors.brandColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: MediaQuery.of(context).padding.top),

                  /// HEADER
                  Container(
                    height: 72,
                    alignment: Alignment.centerLeft,
                    child: NehoCustomGlassEffectButton(
                      onTap: () => Get.back(),
                      imagePath: ImageConstants.backIcon,
                    ),
                  ),

                  /// MAIN SCROLLABLE AREA
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomBaseTextWidget(
                            title: AppConstants.openingMove.tr,
                            fontSize: 32,
                            fontFamily: FontConstant.archivoBold,
                            titleColor: customColors.onBoardTitleColor,
                            height: 1.25,
                          ),

                          CustomBaseTextWidget(
                            title: AppConstants.openingMoveDes.tr,
                            fontSize: 18,
                            fontFamily: FontConstant.archivoRegular,
                            titleColor: customColors.onBoardDescColor,
                            height: 1.25,
                          ),
                          SizedBox(height: 16),

                            Form(
                              key: controller.openingMoveFormKey,
                              autovalidateMode: controller.nameGenderFormAutoValidateMode.value,
                              child: Column(
                                children: [
                                  NehoCustomTextFormField(
                                    textEditingController: controller.myOpeningMove.value,
                                    hintText: AppConstants.openingMoveHint.tr,
                                    maxLine: 1,
                                    focusNode: controller.myOpeningMoveNode.value,
                                    hasFocus: controller.myOpeningMoveNode.value.hasFocus,
                                    customValidator: (value) {
                                      if (value != null && value.isNotEmpty) {
                                        return null;
                                      } else {
                                        return AppConstants.enterOpeningMoveValidText.tr;
                                      }
                                    },
                                    textInputAction: TextInputAction.next,
                                    textInputType: TextInputType.text,
                                  ),
                                  SizedBox(height: 32),
                                ],
                              ),
                            ),

                            /// NOW list is NOT inside another Expanded
                            NehoSelectableList(
                              options: controller.openingMoveOptions,
                              selectedList: controller.openingMoveSelected,
                              onSelect: controller.updateOpeningMove,
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// FOOTER BUTTON
                    SafeArea(
                      child: Obx(() {
                        return NehoCustomButton(
                          buttonText: AppConstants.save.tr,
                          loading: controller.updateProfileLoader.value,
                          onCustomButtonTap: () {
                            if (controller.openingMoveFormKey.currentState!.validate()) {}
                            controller.callUpdateProfileAPI(
                              context: context,
                              updateProfileRequestModel: {
                                "preferred_opening": controller.selectedValue.value.isNotEmpty ? controller.selectedValue.value : controller.myOpeningMove.value.text.trim()
                              },
                            );
                          },
                          isPrimary: true,
                        );
                      }).paddingSymmetric(vertical: 16),
                    ),
                  ],
                ).paddingSymmetric(horizontal: 16)

              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     Container(height: MediaQuery.of(context).padding.top),
              //     Container(
              //       alignment: Alignment.centerLeft,
              //       width: MediaQuery.of(context).size.width,
              //       height: 72,
              //       child: NehoCustomGlassEffectButton(
              //         onTap: () {
              //           Get.back();
              //         },
              //         imagePath: ImageConstants.backIcon,
              //       ),
              //     ),
              //     SizedBox(
              //       width: width,
              //       child: Column(
              //         crossAxisAlignment: CrossAxisAlignment.start,
              //         children: [
              //           SizedBox(height: 8),
              //           CustomBaseTextWidget(
              //             title: AppConstants.openingMove.tr,
              //             fontSize: 32,
              //             fontFamily: FontConstant.archivoBold,
              //             titleColor: customColors.onBoardTitleColor,
              //             height: 1.25,
              //           ),
              //
              //           CustomBaseTextWidget(
              //             title: AppConstants.openingMoveDes.tr,
              //             fontSize: 18,
              //             fontFamily: FontConstant.archivoRegular,
              //             titleColor: customColors.onBoardDescColor,
              //             height: 1.25,
              //           ),
              //           SizedBox(height: 8),
              //           SizedBox(height: 16),
              //           Form(
              //             key: controller.openingMoveFormKey,
              //             autovalidateMode: controller.nameGenderFormAutoValidateMode.value,
              //             child: Column(
              //               children: [
              //                 NehoCustomTextFormField(
              //                   textEditingController: controller.myOpeningMove.value,
              //                   hintText: AppConstants.openingMoveHint.tr,
              //                   maxLine: 1,
              //                   focusNode: controller.myOpeningMoveNode.value,
              //                   hasFocus: controller.myOpeningMoveNode.value.hasFocus,
              //                   customValidator: (value) {
              //                     if (value != null && value.isNotEmpty) {
              //                       return null;
              //                     } else {
              //                       return AppConstants.enterOpeningMoveValidText.tr;
              //                     }
              //                   },
              //                   textInputAction: TextInputAction.next,
              //                   textInputType: TextInputType.text,
              //                 ),
              //
              //                 SizedBox(height: 32),
              //
              //                 Expanded(
              //                   // height: 360,
              //                   child: NehoSelectableList(
              //                     options: controller.openingMoveOptions,
              //                     selectedList: controller.openingMoveSelected,
              //                     onSelect: (value) {
              //                       controller.updateOpeningMove(value); // <-- updates correctly
              //                     },
              //                   ),
              //                 ),
              //               ],
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //     Spacer(),
              //
              //     SafeArea(
              //       child: Obx(() {
              //         return NehoCustomButton(
              //           buttonText: AppConstants.save.tr,
              //           loading: controller.updateProfileLoader.value,
              //           onCustomButtonTap: () {
              //             if (controller.openingMoveFormKey.currentState!.validate()) {}
              //             controller.callUpdateProfileAPI(
              //               context: context,
              //               updateProfileRequestModel: {"preferred_opening": controller.myOpeningMove.value.text.trim()},
              //             );
              //           },
              //           isPrimary: true,
              //         );
              //       }).paddingSymmetric(vertical: 16),
              //     ),
              //   ],
              // ).paddingSymmetric(horizontal: 16),
            ),
          ),
        );
      },
    );
  }
}
