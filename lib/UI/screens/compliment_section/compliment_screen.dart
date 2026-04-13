import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/compliment_section/compliment_controller.dart';
import 'package:neho_app/UI/screens/compliment_section/custom_widgets/neho_custom_circle_painter.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_screen.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:shimmer/shimmer.dart';

class ComplimentScreen extends GetView<ComplimentController> {
  const ComplimentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ComplimentController>(
      init: ComplimentController(authenticationAPIRepository: Get.find()),
      builder: (ComplimentController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: controller.apiLoader.value
              ? HomeShimmer()
              : SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Column(
                    children: [
                      SizedBox(height: MediaQuery.of(context).padding.top),
                      Container(
                        width: double.infinity,
                        height: 72,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            NehoCustomGlassEffectButton(
                              onTap: () {
                                Get.back();
                              },
                            ),
                            Expanded(
                              child: Center(
                                child: CustomBaseTextWidget(
                                  title: controller.matchedUserModelArg.value.name?.capitalizeFirst ?? controller.matchedUserModelArg.value.username?.capitalizeFirst,
                                  fontFamily: FontConstant.archivoMedium,
                                  fontSize: 24,
                                  titleColor: customColors.onBoardTitleColor,
                                ),
                              ),
                            ),
                            NehoCustomCirclePainter(
                              value: controller
                                  .userDataModel
                                  .value
                                  .complimentCount!,
                            ),
                          ],
                        ),
                      ),
                      //Expanded(child: Container(),),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: MediaQuery.of(context).size.height * 0.6,
                                child: PageView(
                                controller: PageController(viewportFraction: 0.7),
                                children: List<Widget>.generate(controller.imageList.length, (index) {
                                  String photoUrl = controller.imageList[index];
                                  return CachedNetworkImage(
                                    key: ValueKey(photoUrl),
                                    cacheManager: CachedNetworkImageProvider.defaultCacheManager,
                                    useOldImageOnUrlChange: true,
                                    width: MediaQuery.of(context).size.width * 0.6,
                                    height: MediaQuery.of(context).size.height * 0.4,
                                    imageUrl: photoUrl,
                                    imageBuilder: (context, imageProvider) => Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: MediaQuery.of(context).size.width * 0.6,
                                        height: MediaQuery.of(context).size.height * 0.4,
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
                                          ),
                                          image: DecorationImage(image: imageProvider, fit: BoxFit.cover, ),
                                        ),
                                        //child: Image(image: imageProvider,),
                                      ),
                                    ),

                                    placeholder: (context, url) => Shimmer.fromColors(
                                      baseColor: customColors.customTextFieldActiveFilledColor!,
                                      highlightColor: Colors.white.withValues(alpha: 0.1),
                                      child: Container(
                                        width: MediaQuery.of(context).size.width * 0.6,
                                        height: MediaQuery.of(context).size.height * 0.6,
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(8.0)),
                                          ),
                                          color: customColors.warningColor!,
                                        ),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) => Shimmer.fromColors(
                                      baseColor: customColors.customTextFieldActiveFilledColor!,
                                      highlightColor: Colors.white.withValues(alpha: 0.1),
                                      child: Container(
                                        width: MediaQuery.of(context).size.width * 0.6,
                                        height: MediaQuery.of(context).size.height * 0.6,
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(Radius.circular(8.0)),
                                          ),
                                          color: customColors.warningColor!,
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                                                        ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      //Expanded(child: Container(),),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              width: 1,
                              color: customColors.customTextFieldBorderColor!,
                            ),
                          ),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Form(
                                key: controller.complimentFormKey,
                                autovalidateMode: controller.complimentFormAutoValidateMode.value,
                                child: Column(
                                  children: [
                                    NehoCustomTextFormField(
                                      textEditingController:
                                          controller.complimentController.value,
                                      hasFocus: controller
                                          .complimentFocusNode
                                          .value
                                          .hasFocus,
                                      focusNode:
                                          controller.complimentFocusNode.value,
                                      inputFormatter: [
                                        LengthLimitingTextInputFormatter(150),
                                      ],
                                      onTextChanged: (value) {
                                        controller.update();
                                      },
                                      maxLine: 3,
                                      minLine: 1,
                                      customValidator: (value) {
                                        if(value != null && value.isNotEmpty) {
                                          return null;
                                        } else {
                                          return AppConstants.enterComplimentText.tr;
                                        }
                                      },
                                    ),
                                    SizedBox(
                                      height: 4,
                                    ),
                                    SizedBox(
                                      width: double.infinity,
                                      child: CustomBaseTextWidget(
                                        title: "${150 - (controller.complimentController.value.text.length)} ${AppConstants.charactersLeftText.tr}",
                                        titleColor: customColors.onBoardTitleColor,
                                        fontFamily: FontConstant.archivoRegular,
                                        fontSize: 14,
                                        titleTextAlign: TextAlign.end,

                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                debugPrint("🔘 Send button tapped");

                                if(controller.complimentFormKey.currentState!.validate()) {
                                  controller.sendCompliment(context : context, matchedUserModel: controller.matchedUserModelArg.value, text : controller.complimentController.value.text);
                                } else {
                                  controller.complimentFormAutoValidateMode.value = AutovalidateMode.onUserInteraction;
                                  controller.update();
                                }

                              },
                              child: Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: customColors.onBoardTitleColor,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: SvgPicture.asset(
                                  ImageConstants.chatSendIcon,
                                  colorFilter: ColorFilter.mode(
                                    customColors.toggleColor ??
                                        Colors.purpleAccent,
                                    BlendMode.srcIn,
                                  ),
                                ).paddingAll(18),
                              ).paddingOnly(left: 8),
                            ),
                          ],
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
