import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class ThingsReallyLikeSelectScreen extends StatelessWidget {
  const ThingsReallyLikeSelectScreen({super.key});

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
                        title: AppConstants.thingsLikeTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.thingsLikeDescText.tr,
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
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: NehoCustomTextFormField(
                          textEditingController:
                              controller.searchController.value,
                          focusNode: controller.searchFocusNode.value,
                          hasFocus: controller.searchFocusNode.value.hasFocus,
                          textInputType: TextInputType.text,
                          textInputAction: TextInputAction.done,
                          hintText: AppConstants.searchThingLikeHintText.tr,
                          prefixIconPath: ImageConstants.searchIcon,
                          onTextChanged: (value) {
                            if (value.isNotEmpty) {
                              controller.thingsLikeModelList.value = controller
                                  .oldThingsLikeModelList
                                  .where(
                                    (element) => element.toLowerCase().contains(
                                      value.toLowerCase(),
                                    ),
                                  )
                                  .toList();
                              controller.update();
                            } else {
                              controller.thingsLikeModelList.value =
                                  controller.oldThingsLikeModelList;
                              controller.update();
                            }
                          },
                        ),
                      ),
                      Visibility(
                        visible: controller.showThingsLikeError.value,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: CustomBaseErrorTextWidget(
                            title: AppConstants.pleaseSelectFiveOptionText.tr,
                          ),
                        ),
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List<Widget>.generate(
                          controller.thingsLikeModelList.length,
                          (index) {
                            String thingsLikeModel = controller
                                .thingsLikeModelList
                                .elementAt(index);
                            return CustomInkWell(
                              onTap: () {
                                if (controller.selectedThingsLikeIndex.contains(
                                  thingsLikeModel,
                                )) {
                                  controller.selectedThingsLikeIndex.remove(
                                    thingsLikeModel,
                                  );
                                } else {
                                  controller.selectedThingsLikeIndex.add(
                                    thingsLikeModel,
                                  );
                                }
                                if (controller
                                    .selectedThingsLikeIndex
                                    .isNotEmpty) {
                                  controller.showThingsLikeError.value = false;
                                  controller.update();
                                } else {
                                  controller.showThingsLikeError.value = true;
                                  controller.update();
                                }
                              },
                              child: Container(
                                height: 56,
                                decoration: ShapeDecoration(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.all(
                                      Radius.circular(8.0),
                                    ),
                                    side: BorderSide(
                                      color:
                                          controller.selectedThingsLikeIndex
                                              .contains(thingsLikeModel)
                                          ? customColors
                                                .customTextFieldActiveBorderColor!
                                          : customColors
                                                .customTextFieldBorderColor!,
                                    ),
                                  ),
                                  color:
                                      controller.selectedThingsLikeIndex
                                          .contains(thingsLikeModel)
                                      ? customColors
                                            .customTextFieldActiveFilledColor!
                                      : customColors
                                            .selectionInActiveColor!,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: CustomBaseTextWidget(
                                    title: thingsLikeModel.tr,
                                    titleColor:
                                        controller.selectedThingsLikeIndex
                                            .contains(thingsLikeModel)
                                        ? customColors.onBoardTitleColor
                                        : customColors.onBoardDescColor,
                                    fontSize: 16,
                                    fontFamily: FontConstant.archivoRegular,
                                  ),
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
