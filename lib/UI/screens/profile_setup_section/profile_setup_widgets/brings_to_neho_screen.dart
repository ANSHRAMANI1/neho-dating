import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class BringsToNehoScreen extends StatelessWidget {
  const BringsToNehoScreen({super.key});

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
                        title: AppConstants.bringsToNehoTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.bringsToNehoDescText.tr,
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
                        visible: controller.showBringsToNehoError.value,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: CustomBaseErrorTextWidget(
                            title: AppConstants.pleaseSelectOptionText.tr,
                          ),
                        ),
                      ),
                      Column(
                        children: List<Widget>.generate(
                          controller.bringsToNehoModelList.length,
                          (index) {
                            String bringsToNehoModel = controller
                                .bringsToNehoModelList
                                .elementAt(index);
                            return CustomInkWell(
                              onTap: () {
                                controller.selectedBringsToNehoIndex.value =
                                    bringsToNehoModel;
                                controller.showBringsToNehoError.value = false;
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
                                          controller
                                              .selectedBringsToNehoIndex
                                              .value
                                              .startsWith(bringsToNehoModel)
                                          ? customColors
                                                .customTextFieldActiveBorderColor!
                                          : customColors
                                                .customTextFieldBorderColor!,
                                    ),
                                  ),
                                  color:
                                      controller.selectedBringsToNehoIndex.value
                                          .startsWith(bringsToNehoModel)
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
                                          title: bringsToNehoModel.tr,
                                          titleColor:
                                              controller
                                                  .selectedBringsToNehoIndex
                                                  .value
                                                  .startsWith(bringsToNehoModel)
                                              ? customColors.onBoardTitleColor
                                              : customColors.onBoardDescColor,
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
                                                controller
                                                    .selectedBringsToNehoIndex
                                                    .value
                                                    .startsWith(
                                                      bringsToNehoModel,
                                                    )
                                                ? customColors
                                                      .onBoardTitleColor!
                                                : customColors
                                                      .customTextFieldBorderColor!,
                                            width:
                                                controller
                                                    .selectedBringsToNehoIndex
                                                    .value
                                                    .startsWith(
                                                      bringsToNehoModel,
                                                    )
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
