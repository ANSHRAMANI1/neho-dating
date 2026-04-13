import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/daily_cosmic_tip_section/daily_cosmic_tip_binding.dart';
import 'package:neho_app/UI/screens/daily_cosmic_tip_section/daily_cosmic_tip_controller.dart';
import 'package:neho_app/UI/screens/daily_cosmic_tip_section/daily_cosmic_tip_screen.dart';
import 'package:neho_app/UI/screens/home_navigation_section/home_navigation_controller.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/likes_view_section/likes_view_binding.dart';
import 'package:neho_app/UI/screens/likes_view_section/likes_view_controller.dart';
import 'package:neho_app/UI/screens/likes_view_section/likes_view_screen.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_binding.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_controller.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_screen.dart';
import 'package:neho_app/infrastructure/commons/constants/color_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/storage_constants.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';
import 'package:shimmer/shimmer.dart';
import '../../../infrastructure/commons/constants/app_constants.dart';
import '../chat_flow_screens/chat_home_screen.dart';
import '../chat_flow_screens/chat_home_screen_binding.dart';
import '../chat_flow_screens/chat_home_screen_controller.dart';
import '../profile_screen_dir/profile_screen.dart';
import '../profile_screen_dir/profile_screen_binding.dart';
import '../profile_screen_dir/profile_screen_controller.dart';

class HomeNavigationScreen extends GetView<HomeNavigationController> {
  const HomeNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeNavigationController>(
      init: HomeNavigationController(authenticationAPIRepository: Get.find()),
      builder: (HomeNavigationController controller) {
        final customColors = Theme.of(context,).extension<MyCustomColors>()!;
        return controller.somethingWrong.value ? Scaffold(
            backgroundColor:  ColorConstants.backgroundColor,
            body: Container(
              color: Colors.white,
              height: double.infinity,
              width: double.infinity,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      ImageConstants.somethingWentWrongIcon,
                    ),
                    CustomBaseTextWidget(
                      title: AppConstants.somethingWentWrong.tr,
                      titleColor: customColors.onBoardTitleColor,
                      fontSize: 24,
                      fontFamily: FontConstant.archivoSemiBold,
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    CustomBaseTextWidget(
                      title: AppConstants.somethingWentWrongDesc.tr,
                      titleColor: customColors.onBoardDescColor,
                      fontSize: 16,
                      titleTextAlign: TextAlign.center,
                      fontFamily: FontConstant.archivoRegular,
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: NehoCustomButton(
                        isPrimary: true,
                        buttonText: AppConstants.retryText.tr,
                      ),
                    ),
                  ],
                ),
              ),
            ))  :  controller.isMaintenance.value ?
        //Maintenance Mode
        Scaffold(
            backgroundColor:  ColorConstants.backgroundColor,
            body: Container(
              color: Colors.white,
              height: double.infinity,
              width: double.infinity,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: SvgPicture.asset(
                        ImageConstants.maintenanceMode,
                        height: 96,
                        width: 75,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: CustomBaseTextWidget(
                        title: AppConstants.maintenanceMode.tr,
                        titleColor: customColors.onBoardTitleColor,
                        fontSize: 24,
                        fontFamily: FontConstant.archivoSemiBold,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 34.0),
                      child: CustomBaseTextWidget(
                        title: controller.afterAPIProfileDataResponseModel.value.appConfiguration?.maintenanceMessage != ''? controller.afterAPIProfileDataResponseModel.value.appConfiguration?.maintenanceMessage ?? AppConstants.maintenanceModeDesc.tr : AppConstants.maintenanceModeDesc.tr,
                        titleColor: customColors.onBoardDescColor,
                        fontSize: 16,
                        titleTextAlign: TextAlign.center,
                        fontFamily: FontConstant.archivoRegular,
                      ),
                    ),
                  ],
                ),
              ),
            )) :
            controller.isBlock.value ?
            Scaffold(
                backgroundColor:  ColorConstants.backgroundColor,
                body: Container(
                  color: Colors.white,
                  height: double.infinity,
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Center(
                      child: Stack(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Center(
                                child: SvgPicture.asset(
                                  ImageConstants.blockAccount,
                                  height: 83,
                                  width: 86,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12.0),
                                child: CustomBaseTextWidget(
                                  title: AppConstants.accountBlock.tr,
                                  titleColor: customColors.onBoardTitleColor,
                                  fontSize: 24,
                                  fontFamily: FontConstant.archivoSemiBold,
                                  titleTextAlign: TextAlign.center,
                                ),
                              ),
                              CustomBaseTextWidget(
                                title: AppConstants.accountBlockDesc.tr,
                                titleColor: customColors.onBoardDescColor,
                                fontSize: 16,
                                titleTextAlign: TextAlign.center,
                                fontFamily: FontConstant.archivoRegular,
                              ),
                              // Spacer(),

                            ],
                          ),
                      Align(
                        alignment: Alignment(0,0.9),
                        child: CustomBaseTextWidget(
                          title: AppConstants.contactHelpCenter.tr,
                          titleColor: customColors.onBoardTitleColor,
                          fontSize: 16,
                          titleTextAlign: TextAlign.center,
                          fontFamily: FontConstant.archivoMedium,
                        ),
                      )
                        ],
                      ),
                    ),
                  ),
                )) :
        Stack(
          children: [
            Scaffold(
              extendBody: true,
              body:Obx(() =>  controller.apiLoader.value ? Shimmer.fromColors(
                baseColor: customColors.customTextFieldActiveFilledColor!,
                highlightColor: Colors.white.withValues(alpha: 0.1),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: MediaQuery.of(context).padding.top),
                      Row(
                        children: [
                          Container(height: 24,width: 24,decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(8))),),
                          SizedBox(width: 100,),
                          Expanded(child: Container(width: 100,height: 24,decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(16))))),
                          Container(height: 24,width: 24,decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(8))),),
                          SizedBox(width: 24,),
                          Container(height: 24,width: 24,decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(8))),),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Container(
                        width: double.infinity,
                        height: 400,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(16.0)),
                          ),
                          color: customColors.warningColor!,
                        ),
                      ),

                      SizedBox(height: 10,),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.48,
                        height: 24,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                          color: customColors.warningColor!,
                        ),
                      ),
                    ],
                  ),
                ),
              ) : SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: IndexedStack(
                  index: controller.currentBottomIndex.value,
                  children: [
                    _loadDailyCosmicTipScreenWithBinding(),
                    _loadLikesViewScreenWithBinding(),
                    _loadMainHomeSwipeScreenWithBinding(),
                    _loadChatScreenWithBinding(),
                    _loadProfileScreenWithBinding(),
                  ],
                ),
               /* child: controller.currentBottomIndex.value == 0
                    ? _loadDailyCosmicTipScreenWithBinding()
                    : controller.currentBottomIndex.value == 1
                    ? _loadLikesViewScreenWithBinding()
                    : controller.currentBottomIndex.value == 2
                    ? _loadMainHomeSwipeScreenWithBinding()
                    : controller.currentBottomIndex.value == 3
                    ? _loadChatScreenWithBinding()
                    : controller.currentBottomIndex.value == 4
                    ? _loadProfileScreenWithBinding()
                    : Container(),*/
              ),),
              bottomNavigationBar: GetBuilder<MainHomeSwipeController>(
                init: MainHomeSwipeController(
                  authenticationAPIRepository: Get.find(),
                ),
                builder: (MainHomeSwipeController mainHomeSwipeController) {
                  return (mainHomeSwipeController.showWidget.value ||
                      mainHomeSwipeController.showCosmicWidget.value)
                      ? Container()
                      : GlassContainer(
                    width: MediaQuery.of(context).size.width,
                    height: 80,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                    color:
                    Theme.of(context).brightness ==
                        Brightness.light
                        ? Colors.black12.withValues(alpha: 0.1)
                        : Colors.white12.withValues(alpha: 0.1),
                    blur: 5,
                    borderColor: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        bottomNavigationBarIconWidget(
                          context: context,
                          index: 0,
                          imagePath: ImageConstants.geminiScreenIcon,
                        ),
                        bottomNavigationBarIconWidget(
                          context: context,
                          index: 1,
                          imagePath: ImageConstants.matchScreenIcon,
                        ),
                        bottomNavigationBarIconWidget(
                          context: context,
                          index: 2,
                          imagePath: ImageConstants.homeScreenIcon,
                        ),
                        bottomNavigationBarIconWidget(
                          context: context,
                          index: 3,
                          imagePath: ImageConstants.chatScreenIcon,
                        ),
                        bottomNavigationBarIconWidget(
                          context: context,
                          index: 4,
                          imagePath: ImageConstants.profileScreenIcon,
                        ),
                      ],
                    ),
                  );
                },
              ),

            ),
            if(controller.showSuggestion.value)
            Material(
            type: MaterialType.transparency,

              child: GlassContainer(
                height: double.infinity,
                width: MediaQuery.of(context).size.width,
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.7),
                    Colors.black.withValues(alpha: 0.4),
                    Colors.black.withValues(alpha: 0.4),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderGradient: LinearGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.4),
                    Colors.white.withValues(alpha: 0.2),
                    Colors.transparent,
                    Colors.white.withValues(alpha: 0.4),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  stops: [0.0, 0.5, 0.6, 1.0],
                ),
                blur: 10.0,
                borderWidth: 1,
                shadowColor: Colors.transparent,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 56,),
                      SizedBox(
                        height: 40,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(child: Container()),
                            NehoCustomGlassEffectButton(
                              onTap: () async{
                                await SharedPreferenceService.saveBoolValue(StorageConstants.showHomeHint, false);
                                controller.showSuggestion.value = false;
                                controller.update();
                              },
                              imagePath: ImageConstants.closeIcon,
                              iconColor:  Colors.white,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 72,),
                      CustomBaseTextWidget(
                        title: AppConstants.getStarted.tr,
                        fontFamily: FontConstant.archivoSemiBold,
                        titleColor: Colors.white,
                        fontSize: 24,
                        titleTextAlign: TextAlign.center,
                        underlineColor: Colors.transparent,
                      ),
                      SizedBox(height: 6),
                      CustomBaseTextWidget(
                        title: AppConstants.getStartedDesc.tr,
                        fontFamily: FontConstant.archivoRegular,
                        titleColor: Colors.white,
                        fontSize: 14,
                        titleTextAlign: TextAlign.center,
                      ),
                      SizedBox(height: 48),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           SizedBox(
                             height: 32,
                             width: 32,
                             child: SvgPicture.asset(ImageConstants.swipeRight),
                           ),
                           SizedBox(width: 20,),
                           RichText(
                             text: TextSpan(
                               text: "${AppConstants.swipe.tr} ",
                               // base text
                               style: TextStyle(
                                 color: Colors.white,
                                 fontSize: 20,
                                 fontFamily: FontConstant.archivoMedium,
                               ),
                               children: <TextSpan>[
                                 TextSpan(
                                   text: AppConstants.right.tr,
                                   style: TextStyle(
                                     color:
                                     customColors.onBoardProfileColor,
                                     fontSize: 20,
                                     fontFamily:
                                     FontConstant.archivoMedium,
                                   ),
                                 ),
                                 TextSpan(
                                   text: " ${AppConstants.toLike.tr}",
                                   style: TextStyle(
                                     color:
                                     Colors.white,
                                     fontSize: 20,
                                     fontFamily:
                                     FontConstant.archivoMedium,
                                   ),
                                 ),
                               ],
                             ),
                           )
                         ],
                      ),
                      SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                           SizedBox(
                             height: 32,
                             width: 32,
                             child: SvgPicture.asset(ImageConstants.swipeLeft),
                           ),
                           SizedBox(width: 20,),
                           RichText(
                             text: TextSpan(
                               text: "${AppConstants.swipe.tr} ",
                               // base text
                               style: TextStyle(
                                 color: Colors.white,
                                 fontSize: 20,
                                 fontFamily: FontConstant.archivoMedium,
                               ),
                               children: <TextSpan>[
                                 TextSpan(
                                   text: AppConstants.left.tr,
                                   style: TextStyle(
                                     color:
                                     customColors.onBoardProfileColor,
                                     fontSize: 20,
                                     fontFamily:
                                     FontConstant.archivoMedium,
                                   ),
                                 ),
                                 TextSpan(
                                   text: " ${AppConstants.toNope.tr}",
                                   style: TextStyle(
                                     color:
                                     Colors.white,
                                     fontSize: 20,
                                     fontFamily:
                                     FontConstant.archivoMedium,
                                   ),
                                 ),
                               ],
                             ),
                           )
                         ],
                      ),
                      SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 32,
                            width: 32,
                            child: SvgPicture.asset(ImageConstants.swipeUp),
                          ).paddingOnly(left: 10),
                          SizedBox(width: 20,),
                          RichText(
                            text: TextSpan(
                              text: "${AppConstants.swipe.tr} ",
                              // base text
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                              children: <TextSpan>[
                                TextSpan(
                                  text: AppConstants.up.tr,
                                  style: TextStyle(
                                    color:
                                    customColors.onBoardProfileColor,
                                    fontSize: 20,
                                    fontFamily:
                                    FontConstant.archivoMedium,
                                  ),
                                ),
                                TextSpan(
                                  text: " ${AppConstants.forAbout.tr}",
                                  style: TextStyle(
                                    color:
                                    Colors.white,
                                    fontSize: 20,
                                    fontFamily:
                                    FontConstant.archivoMedium,
                                  ),
                                ),

                              ],
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        );
      },
    );
  }

  Widget bottomNavigationBarIconWidget({
    required BuildContext context,
    required int index,
    required String imagePath,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return CustomInkWell(
      onTap: () {

        controller.currentBottomIndex.value = index;
        controller.update();

        if(controller.currentBottomIndex.value == 1) {
          LikesViewController likesViewController = Get.put(LikesViewController(authenticationAPIRepository: Get.find()));
          likesViewController.updateData();
        }
        if(controller.currentBottomIndex.value == 3) {
          ChatHomeScreenController chatHomeScreenController = Get.put(ChatHomeScreenController(authenticationAPIRepository: Get.find()));
          chatHomeScreenController.updateData();
        }
      },
      child: Container(
        width: 48,
        height: 48,
        padding: const EdgeInsets.all(8.0),
        child: SvgPicture.asset(
          imagePath,
          colorFilter: ColorFilter.mode(
            controller.currentBottomIndex.value == index
                ? customColors.onBoardTitleColor!
                : customColors.onBoardDescColor!,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

Widget _loadProfileScreenWithBinding() {
  // Only load dependencies once
  if (!Get.isRegistered<ProfileScreenController>()) {
    ProfileScreenBinding().dependencies();
  }
  return ProfileScreen();
}
Widget _loadChatScreenWithBinding() {
  // Only load dependencies once
  if (!Get.isRegistered<ChatHomeScreenController>()) {
    ChatHomeScreenBinding().dependencies();
  }
  return ChatHomeScreen();
}

Widget _loadMainHomeSwipeScreenWithBinding() {
  // Only load dependencies once
  if (!Get.isRegistered<MainHomeSwipeController>()) {
    MainHomeSwipeBinding().dependencies();
  }
  return MainHomeSwipeScreen();
}

Widget _loadLikesViewScreenWithBinding() {
  // Only load dependencies once
  if (!Get.isRegistered<LikesViewController>()) {
    LikesViewBinding().dependencies();
  }
  return LikesViewScreen();
}

Widget _loadDailyCosmicTipScreenWithBinding() {
  // Only load dependencies once
  if (!Get.isRegistered<DailyCosmicTipController>()) {
    DailyCosmicTipBinding().dependencies();
  }
  return DailyCosmicTipScreen();
}
