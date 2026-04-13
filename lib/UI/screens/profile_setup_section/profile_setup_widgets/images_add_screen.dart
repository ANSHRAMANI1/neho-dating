import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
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
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';

class ImagesAddScreen extends StatelessWidget {
  const ImagesAddScreen({super.key});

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
                        title: AppConstants.addImageScreenTitleText.tr,
                        fontSize: 32,
                        fontFamily: FontConstant.archivoBold,
                        titleColor: customColors.onBoardTitleColor,
                        height: 1.25,
                      ),
                      CustomBaseTextWidget(
                        title: AppConstants.addImageScreenDescText.tr,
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
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List<Widget>.generate(controller.imagePathList.length, (
                          index,
                        ) {
                          String imagePath = controller.imagePathList.elementAt(
                            index,
                          );
                          return imagePath.isEmpty
                              ? DottedBorder(
                                  options: RoundedRectDottedBorderOptions(
                                    dashPattern: [4, 4],
                                    strokeWidth: 1,
                                    radius: Radius.circular(8),
                                    color: customColors
                                        .customTextFieldActiveBorderColor!,
                                    padding: const EdgeInsets.all(0),
                                  ),
                                  child: CustomInkWell(
                                    onTap: controller.photoUploading.value
                                        ? () {
                                            MethodConstants.showCustomToastNotification(
                                              message: AppConstants
                                                  .photoUploadingText
                                                  .tr,
                                              status: 0,
                                              title:
                                                  AppConstants.waitText.tr,
                                              toastColor:
                                                  customColors.successColor!,
                                              context: context,
                                            );
                                          }
                                        : () async {
                                            controller.pickedImageIndex.value =
                                                index;
                                            controller.update();

                                            controller.showAddPhotoBottomSheet(
                                              context: context,
                                            );
                                          },
                                    child: Container(
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.28,
                                      height: 140,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.all(
                                                Radius.circular(8.0),
                                              ),
                                        ),
                                        color: customColors
                                            .customTextFieldActiveFilledColor!,
                                      ),
                                      child: Center(
                                        child: Container(
                                          width: 36,
                                          height: 36,
                                          decoration: ShapeDecoration(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadiusGeometry.all(
                                                    Radius.circular(8),
                                                  ),
                                            ),
                                            color:
                                                customColors.onBoardTitleColor,
                                          ),
                                          child: Center(
                                            child: SvgPicture.asset(
                                              ImageConstants.addImageIcon,
                                              colorFilter: ColorFilter.mode(
                                                customColors.toggleColor!,
                                                BlendMode.srcIn,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : imagePath.startsWith("https://")
                              ? CachedNetworkImage(
                                  width:
                                      MediaQuery.of(context).size.width * 0.28,
                                  height: 140,
                                  imageUrl: imagePath,
                                  imageBuilder: (context, imageProvider) => Container(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.28,
                                    height: 140,
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.all(
                                          Radius.circular(8.0),
                                        ),
                                      ),
                                      color: customColors
                                          .customTextFieldActiveFilledColor!,
                                      image: DecorationImage(
                                        image: imageProvider,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    child: Stack(
                                      children: [
                                        Align(
                                          alignment: Alignment.topRight,
                                          child: CustomInkWell(
                                            onTap: () {
                                              controller
                                                      .pickedImageIndex
                                                      .value =
                                                  index;
                                              controller.update();

                                              controller.imagePathList
                                                  .replaceRange(
                                                    controller
                                                        .pickedImageIndex
                                                        .value,
                                                    controller
                                                            .pickedImageIndex
                                                            .value +
                                                        1,
                                                    [""],
                                                  );
                                              controller.update();
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Container(
                                                width: 24,
                                                height: 24,
                                                decoration: ShapeDecoration(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadiusGeometry.all(
                                                          Radius.circular(8),
                                                        ),
                                                  ),
                                                  color: Colors.black
                                                      .withValues(alpha: 0.2),
                                                ),
                                                child: Center(
                                                  child: SvgPicture.asset(
                                                    ImageConstants
                                                        .removeImageIcon,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Visibility(
                                          visible: index == 0,
                                          child: Positioned(
                                            bottom: 8,
                                            left: 8,
                                            child: Container(
                                              height: 24,
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadiusGeometry.all(
                                                        Radius.circular(4),
                                                      ),
                                                ),
                                                color: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 4,
                                                  ),
                                              child: CustomBaseTextWidget(
                                                title: AppConstants.mainText.tr,
                                                titleColor:
                                                    customColors.toggleColor,
                                                fontSize: 10,
                                                fontFamily:
                                                    FontConstant.archivoMedium,
                                                height: 1.6,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  placeholder: (context, url) => Container(
                                    width:
                                        MediaQuery.of(context).size.width *
                                        0.28,
                                    height: 140,
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.all(
                                          Radius.circular(8.0),
                                        ),
                                      ),
                                      color: customColors
                                          .customTextFieldActiveFilledColor!,
                                    ),
                                    child: Stack(
                                      children: [
                                        Positioned(
                                          child: Container(
                                            color: Colors.white.withValues(
                                              alpha: 0.2,
                                            ),
                                          ),
                                        ),
                                        Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      ],
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              : Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.28,
                                  height: 140,
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.all(
                                        Radius.circular(8.0),
                                      ),
                                    ),
                                    color: customColors
                                        .customTextFieldActiveFilledColor!,
                                    image: DecorationImage(
                                      image: FileImage(File(imagePath)),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: Alignment.topRight,
                                        child: CustomInkWell(
                                          onTap: () {
                                            controller.pickedImageIndex.value =
                                                index;
                                            controller.update();

                                            controller.imagePathList
                                                .replaceRange(
                                                  controller
                                                      .pickedImageIndex
                                                      .value,
                                                  controller
                                                          .pickedImageIndex
                                                          .value +
                                                      1,
                                                  [""],
                                                );
                                            controller.update();
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              width: 24,
                                              height: 24,
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadiusGeometry.all(
                                                        Radius.circular(8),
                                                      ),
                                                ),
                                                color: Colors.black.withValues(
                                                  alpha: 0.2,
                                                ),
                                              ),
                                              child: Center(
                                                child: SvgPicture.asset(
                                                  ImageConstants
                                                      .removeImageIcon,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible: index == 0,
                                        child: Positioned(
                                          bottom: 8,
                                          left: 8,
                                          child: Container(
                                            height: 24,
                                            decoration: ShapeDecoration(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.all(
                                                      Radius.circular(4),
                                                    ),
                                              ),
                                              color: customColors
                                                  .onBoardTitleColor,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 4,
                                            ),
                                            child: CustomBaseTextWidget(
                                              title: AppConstants.mainText.tr,
                                              titleColor:
                                                  customColors.toggleColor,
                                              fontSize: 10,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                              height: 1.6,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                        }),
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
