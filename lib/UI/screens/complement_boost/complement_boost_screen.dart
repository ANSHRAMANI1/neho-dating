import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/commons/behaviour/behaviour.dart';
import 'package:neho_app/UI/screens/complement_boost/complement_boost_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/subscription/Widgets/common_subscription_button.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class ComplementBoostScreen extends GetView<ComplementBoostController> {
  const ComplementBoostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight =
        Theme.of(context).brightness == Brightness.light;
    return GetBuilder<ComplementBoostController>(
      init: ComplementBoostController(rewardsAPIRepository: Get.find()),
      builder: (ComplementBoostController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        
        if (controller.isLoading) {
          return Material(
            color: customColors.brandColor, // Or brand color
            child: Center(child: CircularProgressIndicator(color: customColors.loginUpperBgColor,)),
          );
        }

        return  Material(
          color: customColors.brandColor,
          child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light ? ImageConstants.noiseBgLight : ImageConstants.noiseBgDark),
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.customTextFieldActiveFilledColor,
            ),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Container(height: MediaQuery
                            .of(context)
                            .padding
                            .top),
                        SizedBox(
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          height: 72,
                          // padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              CommonSubscriptionSRButton(onTap: (){
                                Get.back();
                              },),
                            ],
                          ),
                        ),
                        SizedBox(height: 24,),

                        CustomBaseTextWidget(
                          title: AppConstants.complements.tr,
                          fontSize: 32,
                          fontFamily: FontConstant.archivoSemiBold,
                          titleColor: customColors.onBoardTitleColor,
                          titleTextAlign: TextAlign.center,
                        ).paddingSymmetric(horizontal: 24,),
                        SizedBox(height: 12,),
                        CommonSubscriptionSRButton(logoColor: customColors.onBoardProfileColor,logoPath: ImageConstants.compliment,),
                        CustomBaseTextWidget(
                          title: AppConstants.standoutComplement.tr,
                          fontSize: 24,
                          fontFamily: FontConstant.archivoSemiBold,
                          titleColor: customColors.onBoardTitleColor,
                          titleTextAlign: TextAlign.center,
                        ).paddingSymmetric(horizontal: 24,vertical: 8),
                        CustomBaseTextWidget(
                          title: AppConstants.standoutComplementDesc.tr,
                          fontSize: 14,
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardDescColor,
                          titleTextAlign: TextAlign.center,
                        ),
                      ],
                    ).paddingSymmetric(horizontal: 16),
                    SizedBox(
                      height: 184, // Increased to accommodate scale
                      child: PageView.builder(
                        controller: controller.pageController,
                        onPageChanged: (index) {
                          controller.selectedPlanIndex.value = index;
                          controller.selectedPlan = controller.plans[index];
                          controller.update();
                        },
                        itemCount: controller.plans.length,
                        scrollBehavior: MyBehavior(),
                        itemBuilder: (context, index) {
                          return AnimatedBuilder(
                            animation: controller.pageController,
                            builder: (context, child) {
                              double value = 1.0;
                              if (controller.pageController.position.haveDimensions) {
                                value = controller.pageController.page! - index;
                                // Smooth scale effect (0.85 to 1.0)
                                value = (1 - (value.abs() * 0.15)).clamp(0.85, 1.0);
                              }

                              return Center(
                                child: Transform.scale(
                                  scale: Curves.easeOut.transform(value),
                                  child: child,
                                ),
                              );
                            },
                            child: GestureDetector(
                              onTap: () {
                                // Smooth animate to selected page
                                controller.pageController.animateToPage(
                                  index,
                                  duration: Duration(milliseconds: 400),
                                  curve: Curves.easeInOutCubic,
                                );
                              },
                              child: Obx(() {
                                final isSelected = index == controller.selectedPlanIndex.value;
                                return AnimatedSwitcher(
                                  duration: Duration(milliseconds: 300),
                                  transitionBuilder: (child, animation) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    );
                                  },
                                  child: buildCard(
                                    context: context,
                                    controller: controller,
                                    index: index,
                                    isSelected: isSelected,
                                    customColors: customColors,
                                    isLight: isLight,
                                    key: ValueKey<bool>(isSelected),
                                  ),
                                );
                              }),
                            ),
                          );
                        },
                      ),
                    ).paddingSymmetric(vertical: 24),
                    SizedBox(height: 24,),


                  ],
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                    height: 105,
                    child: Column(
                      children: [
                        RichText(
                          text: TextSpan(
                            text: AppConstants.oneTimePayment.tr,
                            // base text
                            style: TextStyle(
                              color: customColors.onBoardDescColor,
                              fontSize: 14,
                              fontFamily: FontConstant.archivoRegular,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: AppConstants.readMore.tr,
                                style: TextStyle(
                                  color: customColors.onBoardTitleColor,
                                  fontSize: 14,
                                  fontFamily: FontConstant.archivoMedium,
                                ),
                              ),
                            ],
                          ),
                        ).paddingSymmetric(horizontal: 16),
                        SizedBox(height: 10,),
                        GestureDetector(
                          onTap: (){
                            controller.buyComplimentBoost(context);
                          },
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsetsGeometry.symmetric(vertical: 16),
                            margin: EdgeInsetsGeometry.only(bottom: 12),
                            decoration: BoxDecoration(
                                color: customColors.onBoardTitleColor,
                                borderRadius: BorderRadius.all(Radius.circular(16))
                            ),
                            child: Center(
                              child: CustomBaseTextWidget(
                                title: "${AppConstants.get.tr} ${controller.selectedPlan["boost_number"] ?? ''} ${AppConstants.cosmicBoostFor.tr} ${controller.selectedPlan["price"] ?? ''}",
                                fontSize: 16,
                                fontFamily: FontConstant.archivoMedium,
                                titleColor: customColors.brandColor,
                              ),
                            ),
                          ).paddingSymmetric(horizontal: 16),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );

  }
}


Widget buildCard(
    {
      Key? key,
      required BuildContext context,
      required ComplementBoostController controller,
      required int index,
      required bool isSelected,
      required MyCustomColors customColors,
      required bool isLight,
    }) {
  if (!isSelected) {
    // Unselected card with glass effect
    return SizedBox(
      key: key,
      width: 132,
      height: 184,
      child: GlassContainer.clearGlass(
        blur: 10,
        borderRadius: BorderRadius.circular(12),
        borderWidth: 1.5,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: const [0.1, 0.8],
          colors: isLight
              ? [
            Colors.black.withValues(alpha: 0.01),
            Colors.white.withValues(alpha: 0.08),
          ]
              : [
            Colors.white.withValues(alpha: 0.01),
            Colors.black.withValues(alpha: 0.08),
          ],
        ),
        borderColor: isLight
            ? Colors.white.withValues(alpha: 0.1)
            : Colors.black.withValues(alpha: 0.3),
        borderGradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isLight
              ? [
            Colors.white,
            Colors.white,
          ]
              : [
            Colors.white.withValues(alpha: 0.4),
            Colors.white.withValues(alpha: 0.08),
            Colors.black.withValues(alpha: 0.05),
            Colors.white.withValues(alpha: 0.08),
            Colors.white.withValues(alpha: 0.4),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomBaseTextWidget(
                title: controller.plans[index]["boost_number"].toString(),
                fontSize: 24,
                fontFamily: FontConstant.archivoBold,
                titleColor: customColors.onBoardTitleColor,
              ),
              SizedBox(height: 4,),
              CustomBaseTextWidget(
                title: AppConstants.complements.tr,
                fontSize: 12,
                fontFamily: FontConstant.archivoRegular,
                titleColor: customColors.onBoardDescColor,
              ),
              SizedBox(height: 16),
              CustomBaseTextWidget(
                title: controller.plans[index]["price"],
                fontSize: 16,
                fontFamily: FontConstant.archivoSemiBold,
                titleColor: customColors.onBoardTitleColor,
              ),
              CustomBaseTextWidget(
                title: "${controller.plans[index]["price_per_boost"]} ${AppConstants.each.tr}",
                fontSize: 10,
                fontFamily: FontConstant.archivoRegular,
                titleColor: customColors.onBoardDescColor,
              ),
              SizedBox(height: 16),
              if (controller.plans[index]["save"] != null &&
                  controller.plans[index]["save"] != '')
                Container(
                  height: 28,
                  width: 88,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: customColors.onBoardTitleColor,
                  ),
                  child: Center(
                    child: CustomBaseTextWidget(
                      title: controller.plans[index]["save"],
                      fontSize: 14,
                      fontFamily: FontConstant.archivoSemiBold,
                      titleColor: customColors.brandColor,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  } else {
    // Selected card with gradient background
    return Container(
      key: key,
      height: 184,
      width: 132,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageConstants.boostBG),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.all(Radius.circular(16)),
        border: Border.all(color: customColors.brandColor!, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomBaseTextWidget(
            title: controller.plans[index]["boost_number"].toString(),
              fontSize: 24,
              fontFamily: FontConstant.archivoBold,
              titleColor: customColors.brandColor,
            ),
            SizedBox(height: 4,),
            CustomBaseTextWidget(
            title: AppConstants.complements.tr,
              fontSize: 12,
              fontFamily: FontConstant.archivoRegular,
              titleColor: customColors.brandColor,
            ),
            SizedBox(height: 16),
            CustomBaseTextWidget(
              title: controller.plans[index]["price"],
              fontSize: 16,
              fontFamily: FontConstant.archivoSemiBold,
              titleColor: customColors.brandColor,
            ),
            CustomBaseTextWidget(
              title: "${controller.plans[index]["price_per_boost"]} ${AppConstants.each.tr}",
              fontSize: 10,
              fontFamily: FontConstant.archivoRegular,
              titleColor: customColors.brandColor,
            ),
            SizedBox(height: 16),
            if (controller.plans[index]["save"] != null &&
                controller.plans[index]["save"] != '')
            Container(
                height: 28,
                width: 88,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  color: customColors.loginUpperBgColor,
                ),
                child: Center(
                  child: CustomBaseTextWidget(
                    title: controller.plans[index]["save"],
                    fontSize: 14,
                    fontFamily: FontConstant.archivoSemiBold,
                    titleColor: customColors.primaryButtonBgColor,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
