import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class OpeningMoveQuestionScreen extends StatelessWidget {
  const OpeningMoveQuestionScreen({super.key});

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
                        title: AppConstants.openingMoveTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.openingMoveDescText.tr,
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
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8),
                      Visibility(
                        visible: controller.showOpeningMoveQuestionError.value,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: CustomBaseErrorTextWidget(
                            title: AppConstants
                                .pleaseSelectOneOptionOrWriteOwnMessageText
                                .tr,
                          ),
                        ),
                      ),
                      NehoCustomTextFormField(
                        textEditingController:
                            controller.ownMessageController.value,
                        focusNode: controller.ownMessageFocusNode.value,
                        hasFocus: controller.ownMessageFocusNode.value.hasFocus,
                        textInputType: TextInputType.text,
                        textInputAction: TextInputAction.done,
                        hintText: AppConstants.writeOwnMessageText.tr,
                        onTextChanged: (value) {
                          if (value.isNotEmpty) {
                            if(controller.openingMoveQuestionIndex.value.isNotEmpty) {
                              controller.openingMoveQuestionIndex.value = "";
                              controller.update();
                            }
                          }
                        },
                      ),
                      SizedBox(height: 8),
                      Column(
                        children: List<Widget>.generate(
                          controller.openingMoveQuestionList.length,
                          (index) {
                            String openingMoveQuestionModel = controller
                                .openingMoveQuestionList
                                .elementAt(index);
                            return CustomInkWell(
                              onTap: () {
                                controller.openingMoveQuestionIndex.value =
                                    openingMoveQuestionModel;
                                controller.showOpeningMoveQuestionError.value =
                                    false;
                                controller.ownMessageController.value.text = "";
                                controller.ownMessageFocusNode.value.unfocus();
                                controller.update();
                              },
                              child: Container(
                                width: double.infinity,
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(16),
                                decoration: ShapeDecoration(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.all(
                                      Radius.circular(16.0),
                                    ),
                                    side: BorderSide(
                                      color:
                                          controller
                                              .openingMoveQuestionIndex
                                              .value
                                              .startsWith(
                                                openingMoveQuestionModel,
                                              )
                                          ? customColors
                                                .customTextFieldActiveBorderColor!
                                          : customColors
                                                .customTextFieldBorderColor!,
                                    ),
                                  ),
                                  color:
                                      controller.openingMoveQuestionIndex.value
                                          .startsWith(openingMoveQuestionModel)
                                      ? customColors
                                            .customTextFieldActiveFilledColor!
                                      : customColors.selectionInActiveColor!,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: CustomBaseTextWidget(
                                        title: openingMoveQuestionModel.tr,
                                        titleColor:
                                            controller
                                                .openingMoveQuestionIndex
                                                .value
                                                .startsWith(
                                                  openingMoveQuestionModel,
                                                )
                                            ? customColors.onBoardTitleColor
                                            : customColors.onBoardDescColor,
                                        fontSize: 16,
                                        fontFamily: FontConstant.archivoRegular,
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
                                              controller
                                                  .openingMoveQuestionIndex
                                                  .value
                                                  .startsWith(
                                                    openingMoveQuestionModel,
                                                  )
                                              ? customColors.onBoardTitleColor!
                                              : customColors
                                                    .customTextFieldBorderColor!,
                                          width:
                                              controller
                                                  .openingMoveQuestionIndex
                                                  .value
                                                  .startsWith(
                                                    openingMoveQuestionModel,
                                                  )
                                              ? 6.0
                                              : 1,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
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
