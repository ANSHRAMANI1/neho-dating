import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/commons/behaviour/behaviour.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/on_board/onboard_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/storage_constants.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import '../../../infrastructure/commons/constants/app_constants.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return GetBuilder(
      init: OnboardingController(),
      builder: (OnboardingController controller) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              SizedBox(
                height: double.infinity,
                width: double.infinity,
                child: Stack(
                  children: [
                    AnimatedBackgroundImage(
                      imagePath: controller
                          .pages[controller.currentPage.value]
                          .imagePath,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 300,
                            child: PageView.builder(
                              controller: controller.pageController.value,
                              onPageChanged: controller.onPageChanged,
                              itemCount: controller.pages.length,
                              scrollBehavior: MyBehavior(),
                              itemBuilder: (context, index) {
                                return OnboardingPage(
                                  data: controller.pages[index],
                                  controller: controller,
                                );
                              },
                            ),
                          ),
                        ),

                        // Buttons
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            children: [
                              Obx(
                                () => PageIndicator(
                                  currentPage: controller.currentPage.value,
                                  totalPages: controller.pages.length,
                                  accentColor:
                                      customColors.onBoardProfileColor ??
                                      Color(0XFFFFFFFF),
                                ),
                              ),
                              const SizedBox(height: 32),
                              Row(
                                children: [
                                  Expanded(
                                    child: NehoCustomButton(
                                      buttonText:
                                          AppConstants.createAccountText.tr,
                                      onCustomButtonTap: () async {
                                        await SharedPreferenceService.saveBoolValue(
                                          StorageConstants.showOnboard,
                                          false,
                                        );
                                        Get.offAllNamed(
                                          RoutesConstants.createAccountScreen,
                                        );
                                      },
                                      isPrimary: true,
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: NehoCustomButton(
                                      buttonText: AppConstants.haveAccount.tr,
                                      onCustomButtonTap: () async {
                                        await SharedPreferenceService.saveBoolValue(
                                          StorageConstants.showOnboard,
                                          false,
                                        );
                                        Get.offAllNamed(
                                          RoutesConstants.loginScreen,
                                        );
                                      },
                                      secondary: true,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Terms and Privacy
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              text: 'By signing up, you agree to our',
                              // base text
                              style: TextStyle(
                                color: customColors.brandColor!.withAlpha(50),
                                fontSize: 14,
                                fontFamily: FontConstant.archivoMedium,
                                height: 1.5,
                              ),

                              children: <TextSpan>[
                                TextSpan(
                                  text: " Terms.\n",
                                  style: TextStyle(
                                    color: customColors.brandColor,
                                    fontSize: 14,
                                    fontFamily: FontConstant.archivoMedium,
                                  ),
                                ),
                                TextSpan(
                                  text: "See how we use your data in our",
                                  style: TextStyle(
                                    color:
                                    customColors.brandColor!.withAlpha(50),
                                    fontSize: 14,
                                    fontFamily:
                                    FontConstant.archivoMedium,
                                  ),
                                ),
                                TextSpan(
                                  text: " Privacy Policy.",
                                  style: TextStyle(
                                    color: customColors.brandColor,
                                    fontSize: 14,
                                    fontFamily: FontConstant.archivoMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Individual Onboarding Page
class OnboardingPage extends StatelessWidget {
  final OnboardingData data;
  final OnboardingController controller;

  const OnboardingPage({
    super.key,
    required this.data,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    // final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 72),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomBaseTextWidget(
                  title: data.title,
                  fontSize: 24,
                  fontFamily: FontConstant.archivoSemiBold,
                  titleColor: Colors.white,
                  titleTextAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                CustomBaseTextWidget(
                  title: data.description,
                  fontSize: 16,
                  fontFamily: FontConstant.archivoRegular,
                  titleColor: Colors.white,
                  titleTextAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Page Indicator Widget
class PageIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Color accentColor;

  const PageIndicator({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: SizedBox(
            height: 8,
            width: currentPage == index ? 32 : 12,
            child: currentPage != index
                ? GlassContainer.clearGlass(
                    blur: 10,
                    borderRadius: BorderRadius.circular(16),
                    // ⭐ SAME GRADIENT AS BUTTON ⭐
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.black.withValues(alpha: 0.08),
                        Colors.black.withValues(alpha: 0.01),
                      ],
                    ),

                    // ⭐ SAME BORDER COLOR ⭐
                    borderColor: Colors.white.withValues(alpha: 0.3),

                    // ⭐ SAME BORDER GRADIENT ⭐
                    borderGradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withValues(alpha: 0.2),
                        Colors.white.withValues(alpha: 0.2),
                      ],
                    ),

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: 8,
                      width: 12,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  )
                : AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 8,
                    width: 32,
                    decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
          ),
        );
        // return GlassContainer.clearGlass(
        //   blur: blur,
        //   borderRadius: BorderRadius.circular(radius),
        //   borderWidth: isLight ? 2 : 1.5,
        //
        //   // ⭐ SAME GRADIENT AS BUTTON ⭐
        //   gradient: LinearGradient(
        //     begin: Alignment.topLeft,
        //     end: Alignment.bottomRight,
        //     stops: const [0.1, 0.8],
        //     colors: isLight
        //         ? [
        //       Colors.black.withValues(alpha: 0.08),
        //       Colors.black.withValues(alpha: 0.01),
        //     ]
        //         : [
        //       Colors.white.withValues(alpha: 0.08),
        //       Colors.white.withValues(alpha: 0.01),
        //     ],
        //   ),
        //
        //   // ⭐ SAME BORDER COLOR ⭐
        //   borderColor: isLight
        //       ? Colors.white.withValues(alpha: 0.3)
        //       : Colors.black.withValues(alpha: 0.3),
        //
        //   // ⭐ SAME BORDER GRADIENT ⭐
        //   borderGradient: LinearGradient(
        //     begin: Alignment.topLeft,
        //     end: Alignment.bottomRight,
        //     colors: isLight
        //         ? [
        //       Colors.white.withValues(alpha: 0.2),
        //       Colors.white.withValues(alpha: 0.2),
        //     ]
        //         : [
        //       Colors.white.withValues(alpha: 0.4),
        //       Colors.white.withValues(alpha: 0.08),
        //       Colors.black.withValues(alpha: 0.05),
        //       Colors.white.withValues(alpha: 0.08),
        //       Colors.white.withValues(alpha: 0.4),
        //     ],
        //   ),
        //
        //   child: Container(
        //     width: width,
        //     padding: padding,
        //     decoration: BoxDecoration(
        //       borderRadius: BorderRadius.circular(radius),
        //     ),
        //     constraints: const BoxConstraints(minHeight: 100),
        //     // auto height
        //     child: child,
        //   ),
        // );
      }),
    );
  }
}

class AnimatedBackgroundImage extends StatelessWidget {
  final String imagePath;
  const AnimatedBackgroundImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.3),
            BlendMode.darken,
          ),
        ),
      ),
      duration: Duration(milliseconds: 200),
    );
  }
}
