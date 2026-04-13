import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/shared/network/no_internet_view.dart';

import 'chat_details_screen_controller.dart';

class ChatDetailsScreen extends GetView<ChatDetailsScreenController> {
  const ChatDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatDetailsScreenController>(
      init: Get.find<ChatDetailsScreenController>(),
      builder: (ChatDetailsScreenController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return NoInternet(
          widget: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              resizeToAvoidBottomInset: true,
              body: Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      (Theme.of(context).brightness ==
                              Brightness.light
                          ? ImageConstants.noiseBgLight
                          : ImageConstants.noiseBgDark),
                    ),
                    fit: BoxFit.cover,
                  ),
                ),

                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: MediaQuery.of(context).padding.top),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        height: 72,
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                NehoCustomGlassEffectButton(
                                  onTap: () {
                                    Get.back();
                                  },
                                  imagePath: ImageConstants.backIcon,
                                ),
                                CustomInkWell(
                                  onTap: () {},
                                  child: Container(
                                    width: 40,
                                    clipBehavior: Clip.hardEdge,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Image.network(
                                      controller.userPhotoUrl,
                                      fit: BoxFit.contain,
                                      alignment: Alignment.topCenter,
                                    ),
                                  ).paddingSymmetric(horizontal: 8),
                                ),
                                CustomInkWell(
                                  onTap: () {},

                                  child: CustomBaseTextWidget(
                                    title: controller.userUserName,
                                    fontSize: 16,
                                    fontFamily: FontConstant.archivoMedium,
                                    titleColor: customColors.onBoardTitleColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 24),
                          CustomBaseTextWidget(
                            title:
                                "${controller.userUserName}${AppConstants.chatDetailTitle.tr}",
                            fontSize: 16,
                            fontFamily: FontConstant.archivoMedium,
                            titleColor: customColors.onBoardTitleColor,
                          ),
                          SizedBox(height: 4),
                          CustomBaseTextWidget(
                            title:
                                "${controller.userUserName.tr} ${AppConstants.chatDetailsSubTitle.tr}",
                            fontSize: 12,
                            fontFamily: FontConstant.archivoRegular,
                            titleColor: customColors.onBoardDescColor,
                          ),
                          SizedBox(height: 16),
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color:
                                    customColors
                                        .customTextFieldActiveBorderColor ??
                                    Colors.purpleAccent,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                NehoCustomGlassContainer(
                                  width: double.infinity,
                                  glassPadding: const EdgeInsets.all(16),
                                  borderRadius: 16,

                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      NehoCustomGlassContainer(
                                        glassPadding: EdgeInsets.all(6),
                                        borderRadius: 8,
                                        matching: true,
                                        child: SvgPicture.asset(
                                          ImageConstants.chatQuesIcon,
                                        ),
                                      ),
                                      SizedBox(height: 48),
                                      CustomBaseTextWidget(
                                        title: controller.userOpeningQes.tr,
                                        fontSize: 18,
                                        fontFamily: FontConstant.archivoMedium,
                                        titleColor:
                                            customColors.onBoardTitleColor,
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16.0,
                                  ),
                                  child: Obx(
                                    () => NehoCustomTextFormField(
                                      textEditingController:
                                          controller.firstAnsController.value,
                                      focusNode:
                                          controller.firstAnsFocusNode.value,
                                      hasFocus: controller
                                          .firstAnsFocusNode
                                          .value
                                          .hasFocus,
                                      textInputType: TextInputType.text,
                                      onTextChanged: (value) {
                                        if (value.isNotEmpty) {
                                          controller.replyEnable.value = true;
                                          controller.update();
                                        } else {
                                          controller.replyEnable.value = false;
                                          controller.update();
                                        }
                                      },
                                      textInputAction: TextInputAction.done,
                                      hintText:
                                          AppConstants.firstAnsHintText.tr,
                                    ),
                                  ),
                                ),
                                !controller.replyEnable.value
                                    ? Container(
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.all(
                                                  Radius.circular(8),
                                                ),
                                            side: BorderSide(
                                              color: customColors
                                                  .customTextFieldBorderColor!,
                                            ),
                                          ),
                                          color: customColors
                                              .customTextFieldBorderColor,
                                        ),
                                        child:
                                            CustomBaseTextWidget(
                                              title: AppConstants.reply.tr,
                                              fontSize: 14,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                              titleColor:
                                                  customColors.onBoardDescColor,
                                            ).paddingSymmetric(
                                              horizontal: 16,
                                              vertical: 8,
                                            ),
                                      )
                                    : CustomInkWell(
                                        onTap: () {
                                          if (controller
                                              .firstAnsController
                                              .value
                                              .text
                                              .isEmpty) {
                                            return;
                                          }

                                          controller.callStartConversationAPI(
                                            context: context,
                                          );
                                        },
                                        child: Obx(() {
                                          return Container(
                                            decoration: ShapeDecoration(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.all(
                                                      Radius.circular(8),
                                                    ),
                                                side: BorderSide(
                                                  color: customColors
                                                      .customTextFieldBorderColor!,
                                                ),
                                              ),
                                              color: customColors
                                                  .primaryButtonBgColor,
                                            ),
                                            child:
                                                controller
                                                    .startConversationLoader
                                                    .value
                                                ? SizedBox(
                                                    height: 24,
                                                    width: 24,
                                                    child:
                                                        CircularProgressIndicator(
                                                          color: customColors
                                                              .toggleColor,
                                                        ),
                                                  ).paddingSymmetric(
                                                    horizontal: 23,
                                                    vertical: 4.5,
                                                  )
                                                : CustomBaseTextWidget(
                                                    title:
                                                        AppConstants.reply.tr,
                                                    fontSize: 14,
                                                    fontFamily: FontConstant
                                                        .archivoMedium,
                                                    titleColor: customColors
                                                        .toggleColor,
                                                  ).paddingSymmetric(
                                                    horizontal: 16,
                                                    vertical: 8,
                                                  ),
                                          );
                                        }),
                                      ),
                              ],
                            ),
                          ),
                        ],
                      ).paddingSymmetric(horizontal: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
