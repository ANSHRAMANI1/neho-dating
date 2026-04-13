import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class ValueOfPersonSelectPerson extends StatelessWidget {
  const ValueOfPersonSelectPerson({super.key});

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
                        title: AppConstants.valuePersonTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.valuePersonDescText.tr,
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
                      Visibility(
                        visible: controller.showValuePersonError.value,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: CustomBaseErrorTextWidget(
                            title: AppConstants.pleaseSelectThreeOptionText.tr,
                          ),
                        ),
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List<Widget>.generate(
                          controller.valuePersonModelList.length,
                              (index) {
                            String thingsLikeModel = controller
                                .valuePersonModelList
                                .elementAt(index);
                            return CustomInkWell(
                              onTap: () {
                                if (controller.selectedValuePersonIndex.contains(
                                  thingsLikeModel,
                                )) {
                                  controller.selectedValuePersonIndex.remove(
                                    thingsLikeModel,
                                  );
                                } else {
                                  controller.selectedValuePersonIndex.add(
                                    thingsLikeModel,
                                  );
                                }
                                if (controller
                                    .selectedValuePersonIndex
                                    .isNotEmpty) {
                                  controller.showValuePersonError.value = false;
                                  controller.update();
                                } else {
                                  controller.showValuePersonError.value = true;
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
                                      controller.selectedValuePersonIndex
                                          .contains(thingsLikeModel)
                                          ? customColors
                                          .customTextFieldActiveBorderColor!
                                          : customColors
                                          .customTextFieldBorderColor!,
                                    ),
                                  ),
                                  color:
                                  controller.selectedValuePersonIndex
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
                                    controller.selectedValuePersonIndex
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
