import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/profile_inner_common_widgets.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

import '../../../Infrastructure/Commons/Constants/app_constants.dart';
import '../../common_widgets/neho_custom_button.dart';
import 'profile_inner_flow_screens__controller.dart';

class DrinkingInnerFlowScreen extends GetView<ProfileInnerFLowScreensController> {
  const DrinkingInnerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileInnerFLowScreensController>(
      init: Get.find<ProfileInnerFLowScreensController>(),
      builder: (ProfileInnerFLowScreensController controller) {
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
              color: customColors.brandColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: MediaQuery.of(context).padding.top),
                Container(
                  alignment: Alignment.centerLeft,
                  width: MediaQuery.of(context).size.width,
                  height: 72,
                  child: NehoCustomGlassEffectButton(
                    onTap: () {
                      Get.back();
                    },
                    imagePath: ImageConstants.backIcon,
                  ),
                ),

                Expanded(
                  child: NehoSelectableOptionsSection(
                    title: AppConstants.drinking.tr,
                    description: AppConstants.drinkingDescription.tr,
                    options: controller.drinkingOptions,
                    selectedList: controller.drinkingSelected,
                    multiSelect: false,
                    onSelect: (value) {
                      controller.updateDrinking(value); // <-- updates correctly
                    },
                  ),
                ),

                SafeArea(
                  child: Obx(() {
                    return NehoCustomButton(
                      buttonText: AppConstants.saveChanges.tr,
                      loading: controller.updateProfileLoader.value,
                      onCustomButtonTap: () {
                        controller.callUpdateProfileAPI(
                          context: context,
                          updateProfileRequestModel: {
                            "lifestyle": {
                              "drinking": controller.drinkingSelected.first,
                              "smoking": controller.smokingSelected.first,
                              "workout": controller.exerciseSelected.first,
                              "star_sign": controller.starSignSelected.first,
                            },
                          },
                        );
                      },
                      isPrimary: true,
                    );
                  }).paddingSymmetric(vertical: 16),
                ),
              ],
            ).paddingSymmetric(horizontal: 16),
          ),
        );
      },
    );
  }
}
