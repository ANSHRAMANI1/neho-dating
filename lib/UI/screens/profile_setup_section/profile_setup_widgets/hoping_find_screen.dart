import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/profile_setup_main_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class HopingFindScreen extends StatelessWidget {
  const HopingFindScreen({super.key});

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
                        title: AppConstants.hopingToFindTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.hopingToFindDescText.tr,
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
                        visible: controller.showHopingFindError.value,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: CustomBaseErrorTextWidget(
                            title: AppConstants.pleaseSelectOptionText.tr,
                          ),
                        ),
                      ),
                      Column(
                        children: List<Widget>.generate(
                          controller.hopingFindModelList.length,
                          (index) {
                            String hopingFindModel = controller
                                .hopingFindModelList
                                .elementAt(index);
                            return CustomInkWell(
                              onTap: () {
                                if (controller.selectedHopingFindIndex.contains(
                                  hopingFindModel,
                                )) {
                                  controller.selectedHopingFindIndex.remove(
                                    hopingFindModel,
                                  );
                                } else {
                                  controller.selectedHopingFindIndex.add(hopingFindModel);
                                }
                                if (controller
                                    .selectedHopingFindIndex
                                    .isNotEmpty) {
                                  controller.showHopingFindError.value = false;
                                  controller.update();
                                } else {
                                  controller.showHopingFindError.value = true;
                                  controller.update();
                                }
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
                                          controller.selectedHopingFindIndex
                                              .contains(hopingFindModel)
                                          ? customColors
                                                .customTextFieldActiveBorderColor!
                                          : customColors
                                                .customTextFieldBorderColor!,
                                    ),
                                  ),
                                  color:
                                      controller.selectedHopingFindIndex
                                          .contains(hopingFindModel)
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
                                          title: hopingFindModel.tr,
                                          titleColor:
                                              controller.selectedHopingFindIndex
                                                  .contains(hopingFindModel)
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
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.all(
                                                  Radius.circular(4.0),
                                                ),
                                            side: BorderSide(
                                              color:
                                                  controller
                                                      .selectedHopingFindIndex
                                                      .contains(hopingFindModel)
                                                  ? customColors
                                                        .onBoardTitleColor!
                                                  : customColors
                                                        .customTextFieldBorderColor!,
                                            ),
                                          ),
                                          color:
                                              controller.selectedHopingFindIndex
                                                  .contains(hopingFindModel)
                                              ? customColors.onBoardTitleColor!
                                              : Colors.transparent,
                                        ),
                                        child:
                                            controller.selectedHopingFindIndex
                                                .contains(hopingFindModel)
                                            ? Icon(
                                                Icons.check,
                                                color: customColors
                                                    .primaryButtonTextColor,
                                                size: 16,
                                              )
                                            : Container(),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: SvgPicture.asset(ImageConstants.infoIcon, colorFilter: ColorFilter.mode(customColors.onBoardDescColor!, BlendMode.srcIn),),
                          ),
                          SizedBox(width: 8,),
                          Expanded(child: CustomBaseTextWidget(
                            title: AppConstants.hopingFindNoticeText.tr,
                            titleColor: customColors.onBoardDescColor,
                            fontSize: 18,
                            fontFamily: FontConstant.archivoRegular,
                          ),),
                        ],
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
