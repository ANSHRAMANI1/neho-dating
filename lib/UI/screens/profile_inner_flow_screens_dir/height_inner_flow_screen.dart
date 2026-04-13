import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

import '../../../infrastructure/commons/constants/font_constant.dart';
import '../../common_widgets/custom_height_picker.dart';
import '../../common_widgets/neho_custom_button.dart';
import '../../commons/text_widgets/base/custom_base_text_widget.dart';
import 'profile_inner_flow_screens__controller.dart';

class HeightInnerFlowScreen extends GetView<ProfileInnerFLowScreensController> {
  const HeightInnerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileInnerFLowScreensController>(
      init: Get.find<ProfileInnerFLowScreensController>(),
      builder: (ProfileInnerFLowScreensController controller) {
        final width = MediaQuery.of(context).size.width;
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
                SizedBox(
                  width: width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 8),
                      CustomBaseTextWidget(
                        title: AppConstants.height.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),

                      CustomBaseTextWidget(
                        title: AppConstants.heightDescription.tr,
                        fontSize: 18,
                        fontFamily: FontConstant.archivoRegular,
                        titleColor: customColors.onBoardDescColor,
                        height: 1.25,
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
                CustomHeightPicker(
                  minCm: 140,
                  maxCm: 240,
                  initialCm: controller.selectedHeight.value,
                  onChanged: (cm) {
                    controller.selectedHeight.value = cm;
                    controller.update();
                  },
                  itemExtent: 44,
                  selectedTextStyle: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
                  normalTextStyle: TextStyle(fontSize: 18, color: Colors.grey[400]),
                ).paddingSymmetric(vertical: 16),
                Spacer(),

                SafeArea(
                  child: Obx(() {
                    return NehoCustomButton(
                      buttonText: AppConstants.saveChanges.tr,
                      loading: controller.updateProfileLoader.value,
                      onCustomButtonTap: () {
                        controller.callUpdateProfileAPI(context: context, updateProfileRequestModel: {"height": "${controller.selectedHeight.value.toString()} cm"});

                      },
                      isPrimary: true,
                    );
                  }).paddingSymmetric(vertical: 16),
                ), ],
            ).paddingSymmetric(horizontal: 16),
          ),
        );
      },
    );
  }
}
