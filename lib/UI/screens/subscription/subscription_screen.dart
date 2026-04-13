import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/commons/behaviour/behaviour.dart';
import 'package:neho_app/UI/screens/subscription/Widgets/features_common_row.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/subscription/Widgets/common_subscription_button.dart';
import 'package:neho_app/UI/screens/subscription/subscription_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class SubscriptionScreen extends GetView<SubscriptionController> {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight =
        Theme.of(context).brightness == Brightness.light;

    return GetBuilder<SubscriptionController>(
      init: SubscriptionController(),
      builder: (SubscriptionController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Material(
          color: customColors.brandColor,
          child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark),
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.customTextFieldActiveFilledColor,
            ),
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Container(
                              height: MediaQuery.of(context).padding.top),
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: 72,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CommonSubscriptionSRButton(
                                  onTap: () {
                                    Get.back();
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 24),
                          CustomBaseTextWidget(
                            title: AppConstants.premium.tr,
                            fontSize: 32,
                            fontFamily: FontConstant.archivoSemiBold,
                            titleColor: customColors.onBoardTitleColor,
                            titleTextAlign: TextAlign.center,
                          ).paddingSymmetric(horizontal: 24),
                          SizedBox(height: 12),
                          CommonSubscriptionSRButton(
                            logoColor: customColors.onBoardProfileColor,
                            logoPath: ImageConstants.homeBoostIcon,
                          ),
                          CustomBaseTextWidget(
                            title: AppConstants.subscriptionHeadline.tr,
                            fontSize: 24,
                            fontFamily: FontConstant.archivoSemiBold,
                            titleColor: customColors.onBoardTitleColor,
                            titleTextAlign: TextAlign.center,
                          ).paddingSymmetric(horizontal: 24, vertical: 8),
                          CustomBaseTextWidget(
                            title: AppConstants.subscriptionHeadline.tr,
                            fontSize: 14,
                            fontFamily: FontConstant.archivoSemiBold,
                            titleColor: customColors.onBoardTitleColor,
                          ),
                        ],
                      ).paddingSymmetric(horizontal: 16),
                      
                      // Plans Section
                      Obx(() {
                        if (controller.isLoading.value) {
                          return SizedBox(
                            height: 152,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: customColors.onBoardTitleColor,
                              ),
                            ),
                          );
                        }

                        if (controller.packages.isEmpty) {
                          return _buildFallbackPlans(
                            context,
                            controller,
                            customColors,
                            isLight,
                          );
                        }

                        return _buildRevenueCatPlans(
                          context,
                          controller,
                          customColors,
                          isLight,
                        );
                      }),
                      
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonFeaturesRow(
                              imagePath: ImageConstants.subFullDimension,
                              title: AppConstants.compatibilityInsights.tr,
                              subtitle: AppConstants.compatibilityInsightsDesc.tr),
                          CommonFeaturesRow(
                              imagePath: ImageConstants.subFullMessage,
                              title: AppConstants.unlimitedMSG.tr,
                              subtitle: AppConstants.unlimitedMSGDesc.tr),
                          CommonFeaturesRow(
                              imagePath: ImageConstants.subCosmicBoost,
                              title: AppConstants.boostPerWeek.tr,
                              subtitle: AppConstants.boostPerWeekDesc.tr),
                          CommonFeaturesRow(
                              imagePath: ImageConstants.subCompliment,
                              title: AppConstants.complimentWeek.tr,
                              subtitle: AppConstants.complimentWeekDesc.tr),
                          CommonFeaturesRow(
                              imagePath: ImageConstants.subDestinationWeek,
                              title: AppConstants.matchOfWeek.tr,
                              subtitle: AppConstants.matchOfWeekDesc.tr),
                          CommonFeaturesRow(
                              imagePath: ImageConstants.subFilter,
                              title: AppConstants.advanceFilter.tr,
                              subtitle: AppConstants.advanceFilterDesc.tr),
                          CommonFeaturesRow(
                              imagePath: ImageConstants.subAICompablity,
                              title: AppConstants.aiCompatibility.tr,
                              subtitle: AppConstants.aiCompatibilityDesc.tr),
                          CommonFeaturesRow(
                              imagePath: ImageConstants.subSpecialBadge,
                              title: AppConstants.specialBadge.tr,
                              subtitle: AppConstants.specialBadgeDesc.tr),
                        ],
                      ).paddingSymmetric(horizontal: 16),
                      SizedBox(height: 24),
                      
                      // Start 7-Day Free Trial Button
                      Obx(() => GestureDetector(
                        onTap: controller.isPurchasing.value
                            ? null
                            : () => controller.purchaseSelectedPackage(),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsetsGeometry.symmetric(vertical: 16),
                          margin: EdgeInsetsGeometry.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: controller.isPurchasing.value
                                ? customColors.onBoardTitleColor?.withValues(alpha: 0.5)
                                : customColors.onBoardTitleColor,
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                          ),
                          child: Center(
                            child: controller.isPurchasing.value
                                ? SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: customColors.brandColor,
                                    ),
                                  )
                                : Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CustomBaseTextWidget(
                                        title: 'Start 7-Day Free Trial',
                                        fontSize: 16,
                                        fontFamily: FontConstant.archivoSemiBold,
                                        titleColor: customColors.brandColor,
                                      ),
                                      if (controller.packages.isNotEmpty)
                                        CustomBaseTextWidget(
                                          title: 'then ${controller.packages[controller.selectedPlanIndex.value].storeProduct.priceString}/${controller.getPeriodString(controller.packages[controller.selectedPlanIndex.value])}',
                                          fontSize: 12,
                                          fontFamily: FontConstant.archivoRegular,
                                          titleColor: customColors.brandColor?.withValues(alpha: 0.7),
                                        ),
                                    ],
                                  ),
                          ),
                        ),
                      )).paddingSymmetric(horizontal: 16),
                      
                      // Restore Purchases Link
                      GestureDetector(
                        onTap: () => controller.restorePurchases(),
                        child: RichText(
                          text: TextSpan(
                            text: AppConstants.cancelPlan.tr,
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
                        ),
                      ),
                      
                      SizedBox(height: 12),
                      
                      // Restore Purchases Button
                      GestureDetector(
                        onTap: () => controller.restorePurchases(),
                        child: Text(
                          'Restore Purchases',
                          style: TextStyle(
                            color: customColors.onBoardTitleColor,
                            fontSize: 14,
                            fontFamily: FontConstant.archivoMedium,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      
                      SizedBox(height: 32),
                    ],
                  ),
                ),
                
                // Loading overlay during purchase
                Obx(() => controller.isPurchasing.value
                    ? Container(
                        color: Colors.black.withValues(alpha: 0.3),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: customColors.onBoardTitleColor,
                          ),
                        ),
                      )
                    : SizedBox.shrink()),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Build plans from RevenueCat packages
  Widget _buildRevenueCatPlans(
    BuildContext context,
    SubscriptionController controller,
    MyCustomColors customColors,
    bool isLight,
  ) {
    return SizedBox(
      height: 152,
      child: PageView.builder(
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.selectedPlanIndex.value = index;
          controller.update();
        },
        itemCount: controller.packages.length,
        scrollBehavior: MyBehavior(),
        itemBuilder: (context, index) {
          final package = controller.packages[index];
          final planData = controller.getPlanData(package);
          
          return AnimatedBuilder(
            animation: controller.pageController,
            builder: (context, child) {
              double value = 1.0;
              if (controller.pageController.position.haveDimensions) {
                value = controller.pageController.page! - index;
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
                controller.pageController.animateToPage(
                  index,
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeInOutCubic,
                );
              },
              child: Obx(() {
                final isSelected =
                    index == controller.selectedPlanIndex.value;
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
                    planData: planData,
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
    ).paddingSymmetric(vertical: 24);
  }

  /// Build fallback plans when RevenueCat is not available
  Widget _buildFallbackPlans(
    BuildContext context,
    SubscriptionController controller,
    MyCustomColors customColors,
    bool isLight,
  ) {
    final plans = controller.fallbackPlans;
    
    return SizedBox(
      height: 152,
      child: PageView.builder(
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.selectedPlanIndex.value = index;
          controller.update();
        },
        itemCount: plans.length,
        scrollBehavior: MyBehavior(),
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: controller.pageController,
            builder: (context, child) {
              double value = 1.0;
              if (controller.pageController.position.haveDimensions) {
                value = controller.pageController.page! - index;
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
                controller.pageController.animateToPage(
                  index,
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeInOutCubic,
                );
              },
              child: Obx(() {
                final isSelected =
                    index == controller.selectedPlanIndex.value;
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
                    planData: plans[index],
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
    ).paddingSymmetric(vertical: 24);
  }
}

Widget buildCard({
  Key? key,
  required BuildContext context,
  required Map<String, String> planData,
  required int index,
  required bool isSelected,
  required MyCustomColors customColors,
  required bool isLight,
}) {
  if (!isSelected) {
    // Unselected card with glass effect
    return SizedBox(
      key: key,
      width: 210,
      height: 132,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomBaseTextWidget(
                    title: planData["title"] ?? '',
                    fontSize: 14,
                    fontFamily: FontConstant.archivoRegular,
                    titleColor: customColors.onBoardDescColor,
                  ),
                  Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: customColors.customTextFieldBorderColor!,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(100)),
                    ),
                  )
                ],
              ),
              CustomBaseTextWidget(
                title: planData["price"] ?? '',
                fontSize: 24,
                fontFamily: FontConstant.archivoSemiBold,
                titleColor: customColors.onBoardTitleColor,
              ),
              SizedBox(height: 14),
              if (planData["save"] != null && planData["save"] != '')
                Container(
                  height: 28,
                  width: 88,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: customColors.onBoardTitleColor,
                  ),
                  child: Center(
                    child: CustomBaseTextWidget(
                      title: planData["save"]!,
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
      height: 132,
      width: 210,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImageConstants.subscriptionCardBg),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.all(Radius.circular(16)),
        border: Border.all(color: customColors.brandColor!, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomBaseTextWidget(
                  title: planData["title"] ?? '',
                  fontSize: 14,
                  fontFamily: FontConstant.archivoRegular,
                  titleColor: customColors.brandColor,
                ),
                Container(
                  height: 20,
                  width: 20,
                  decoration: BoxDecoration(
                    color: customColors.brandColor,
                    border: Border.all(
                      color: customColors.onBoardTitleColor!,
                      width: 6,
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(100)),
                  ),
                )
              ],
            ),
            CustomBaseTextWidget(
              title: planData["price"] ?? '',
              fontSize: 24,
              fontFamily: FontConstant.archivoSemiBold,
              titleColor: customColors.brandColor,
            ),
            SizedBox(height: 14),
            if (planData["save"] != null && planData["save"] != '')
              Container(
                height: 28,
                width: 88,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  color: customColors.brandColor,
                ),
                child: Center(
                  child: CustomBaseTextWidget(
                    title: planData["save"]!,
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
