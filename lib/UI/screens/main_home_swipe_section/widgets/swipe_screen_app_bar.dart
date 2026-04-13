import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

class SwipeScreenAppBar extends StatelessWidget {
  const SwipeScreenAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainHomeSwipeController>(
      init: MainHomeSwipeController(authenticationAPIRepository: Get.find()),
      builder: (MainHomeSwipeController mainHomeSwipeController) {
        return Container(
          width: MediaQuery.of(context).size.width,
          height: 72,
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(ImageConstants.appBarLogo),
                  SizedBox(width: 8),
                  Image.asset(
                    ImageConstants.appBarLogo,
                    color: Colors.transparent,
                  ),
                ],
              ),
              GlassContainer(
                width: 76,
                height: 40,
                padding: const EdgeInsets.all(4.0),
                color: Color(0XFFF7A3FF).withValues(alpha: 0.5),
                borderGradient: LinearGradient(
                  colors: [
                    Colors.white,
                    Color(0XFFF7A3FF).withValues(alpha: 0.5),
                    Colors.transparent,
                    Color(0XFFF7A3FF).withValues(alpha: 0.5),
                    Colors.white,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  stops: [0.0, 0.3, 0.5, 0.7, 1.0],
                ),
                borderRadius: BorderRadius.all(Radius.circular(20)),
                borderWidth: 1.5,
                blur: 20,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withValues(alpha: 0.2),
                    blurRadius: 5,
                    blurStyle: BlurStyle.inner,
                  ),
                ],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomInkWell(
                      onTap: () {
                        if (mainHomeSwipeController.selectedIndex.value != 0) {

                          mainHomeSwipeController.selectedIndex.value = 0;
                          mainHomeSwipeController.astroBg.value = false;
                          mainHomeSwipeController.apiCallLoader.value = true;
                          mainHomeSwipeController.update();
                          mainHomeSwipeController.generalCurrentIndex.value = 0;
                          mainHomeSwipeController.matchedUserModelList.clear();
                          mainHomeSwipeController.update();
                          mainHomeSwipeController.loadProfileAndMatchedData(
                            context: context,
                            scoreType: "general",
                          );
                        }
                      },
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.horizontal(
                              left: Radius.circular(16),
                              right: Radius.circular(4),
                            ),
                          ),
                          color:
                              mainHomeSwipeController.selectedIndex.value == 0
                              ? Colors.black
                              : Colors.transparent,
                        ),
                        child: SvgPicture.asset(
                          ImageConstants.homeTabMatchIcon,
                          colorFilter: ColorFilter.mode(
                            mainHomeSwipeController.selectedIndex.value == 0
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.5),
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                    CustomInkWell(
                      onTap: () {
                        if (mainHomeSwipeController.selectedIndex.value != 1) {
                          mainHomeSwipeController.currentCosmicIndex.value = 0;
                          mainHomeSwipeController.selectedIndex.value = 1;
                          mainHomeSwipeController.astroBg.value = true;
                          mainHomeSwipeController.apiCosmicCallLoader.value = true;
                          mainHomeSwipeController.update();
                          mainHomeSwipeController.cosmicCurrentIndex.value = 0;
                          mainHomeSwipeController.matchedCosmicUserModelList
                              .clear();

                          mainHomeSwipeController.update();
                          mainHomeSwipeController.loadMainData(
                            context: context,
                            scoreType: "cosmic",
                          );
                        }
                      },
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.horizontal(
                              left: Radius.circular(4),
                              right: Radius.circular(16),
                            ),
                          ),
                          color:
                              mainHomeSwipeController.selectedIndex.value == 1
                              ? Colors.black
                              : Colors.transparent,
                        ),
                        child: SvgPicture.asset(
                          ImageConstants.homeTabAstroIcon,
                          colorFilter: ColorFilter.mode(
                            mainHomeSwipeController.selectedIndex.value == 1
                                ? Color(0XFFFFFFFF)
                                : Colors.white.withValues(alpha: 0.5),
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  NehoCustomGlassEffectButton(
                    onTap: () {
                      Get.toNamed(RoutesConstants.notificationScreen);
                    },
                    imagePath: ImageConstants.notificationIcon,
                  ),
                  SizedBox(width: 8),
                  NehoCustomGlassEffectButton(
                    onTap: () async {
                      log(
                        "stored UserData Model : ${userDataModelToJson(mainHomeSwipeController.storedUserDataModel)}",
                      );
                      log("AppConstants.advanceFilterRequestModel.relationshipGoal : navigation ${AppConstants.advanceFilterRequestModel.relationshipGoal}");
                      final result = await Get.toNamed(
                        RoutesConstants.applyFilterScreen,
                      );

                      if(result != null) {
                        if(result is String && result == "filter_apply") {
                          if(context.mounted) {
                            mainHomeSwipeController.refreshData(context : context);
                          }
                        }
                      }
                    },
                    imagePath: ImageConstants.filterIcon,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
