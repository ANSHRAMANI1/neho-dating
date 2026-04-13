import 'dart:developer';
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_shimmer.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/edit_profile_screen_dir/edit_profile_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';

import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:shimmer/shimmer.dart';

import '../../../infrastructure/commons/constants/app_constants.dart';
import '../../../infrastructure/commons/constants/font_constant.dart';
import '../../../infrastructure/commons/constants/method_constants.dart';
import '../../common_widgets/common_glass_container.dart';
import '../../common_widgets/common_inkwell_button.dart';

class EditProfileScreen extends GetView<EditProfileScreenController> {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditProfileScreenController>(
      init: Get.find<EditProfileScreenController>(),
      builder: (EditProfileScreenController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        final data = controller.userProfileModel.value;
        return Material(
          color: customColors.brandColor,
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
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
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(height: MediaQuery.of(context).padding.top),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 72,
                    // padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        NehoCustomGlassEffectButton(
                          onTap: () {
                            Get.back();
                          },
                          imagePath: ImageConstants.backIcon,
                        ),
                        SizedBox(width: 12),
                        CustomBaseTextWidget(
                          title: AppConstants.editProfile.tr,
                          titleColor: customColors.onBoardTitleColor,
                          fontFamily: FontConstant.archivoSemiBold,
                          fontSize: 24,
                        ),
                      ],
                    ),
                  ).paddingSymmetric(horizontal: 16),
                  controller.profileLoader.value
                      ? CommonProfileShimmer()
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomBaseTextWidget(
                              title: AppConstants.profileStrength.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoMedium,
                              fontSize: 18,
                            ),

                            data.howMuchProfileCompleted != null &&
                                    data.howMuchProfileCompleted! < 100
                                ? NehoProfileRowTile(
                                    title:
                                        "${data.howMuchProfileCompleted}% ${AppConstants.complete.tr}",

                                    leadingIconColor:
                                        customColors.onBoardTitleColor,
                                    leadingIcon: ImageConstants.profileIcon,
                                    onTap: data.howMuchProfileCompleted != 100
                                        ? () async {
                                      final result= await Get.toNamed(
                                              RoutesConstants
                                                  .profileStrengthInnerFlowScreen,
                                              arguments: controller
                                                  .userProfileModel
                                                  .value,
                                            );
                                            if (result != null && context.mounted ) {
                                              await controller.getProfileDataAPI(context: context);
                                            }
                                          }
                                        : () {},
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: customColors.loginUpperBgColor,
                                    ),
                                    width: double.infinity,
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        NehoCustomGlassEffectButton2(
                                          onTap: () {},
                                          imagePath: ImageConstants.profileIcon,
                                          iconColor:
                                              customColors.onBoardProfileColor,
                                        ).paddingOnly(right: 12),

                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            CustomBaseTextWidget(
                                              title:
                                                  "${data.howMuchProfileCompleted}% ${AppConstants.complete.tr}",
                                              titleColor: customColors
                                                  .onBoardTitleColor,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                              fontSize: 16,
                                            ),
                                            SizedBox(
                                              width: 250,
                                              child: CustomBaseTextWidget(
                                                maxLine: 1,
                                                title:
                                                    "Your Profile fully completed",
                                                titleColor: customColors
                                                    .onBoardDescColor,
                                                fontFamily:
                                                    FontConstant.archivoRegular,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ).paddingSymmetric(horizontal: 12, vertical: 12),
                                  ),
                            SizedBox(height: 16),
                            CustomBaseTextWidget(
                              title: AppConstants.photos.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoMedium,
                              fontSize: 18,
                            ),
                            CustomBaseTextWidget(
                              title: AppConstants.photosSubtitle.tr,
                              titleColor: customColors.onBoardDescColor,
                              fontFamily: FontConstant.archivoRegular,
                              fontSize: 14,
                            ),
                            SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              // padding: const EdgeInsets.all(16.0),
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 8),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: List<Widget>.generate(controller.imagePathList.length, (
                                        index,
                                      ) {
                                        String imagePath = controller
                                            .imagePathList
                                            .elementAt(index);
                                        return imagePath.isEmpty
                                            ? DottedBorder(
                                                options:
                                                    RoundedRectDottedBorderOptions(
                                                      dashPattern: [4, 4],
                                                      strokeWidth: 1,
                                                      radius: Radius.circular(
                                                        8,
                                                      ),
                                                      color: customColors
                                                          .customTextFieldActiveBorderColor!,
                                                      padding:
                                                          const EdgeInsets.all(
                                                            0,
                                                          ),
                                                    ),
                                                child: CustomInkWell(
                                                  onTap:
                                                      controller
                                                          .photoUploading
                                                          .value
                                                      ? () {
                                                          MethodConstants.showCustomToastNotification(
                                                            message: AppConstants
                                                                .photoUploadingText
                                                                .tr,
                                                            status: 0,
                                                            title: AppConstants
                                                                .waitText
                                                                .tr,
                                                            toastColor:
                                                                customColors
                                                                    .successColor!,
                                                            context: context,
                                                          );
                                                        }
                                                      : () async {
                                                          controller
                                                                  .pickedImageIndex
                                                                  .value =
                                                              index;
                                                          controller.update();

                                                          controller
                                                              .showAddPhotoBottomSheet(
                                                                context:
                                                                    context,
                                                              );
                                                        },
                                                  child: Container(
                                                    width:
                                                        MediaQuery.of(
                                                          context,
                                                        ).size.width *
                                                        0.28,
                                                    height: 140,
                                                    decoration: ShapeDecoration(
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadiusGeometry.all(
                                                              Radius.circular(
                                                                8.0,
                                                              ),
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
                                                                  Radius.circular(
                                                                    8,
                                                                  ),
                                                                ),
                                                          ),
                                                          color: customColors
                                                              .onBoardTitleColor,
                                                        ),
                                                        child: Center(
                                                          child: SvgPicture.asset(
                                                            ImageConstants
                                                                .addImageIcon,
                                                            colorFilter:
                                                                ColorFilter.mode(
                                                                  customColors
                                                                      .toggleColor!,
                                                                  BlendMode
                                                                      .srcIn,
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
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.width *
                                                    0.28,
                                                height: 140,
                                                imageUrl: imagePath,
                                                imageBuilder: (context, imageProvider) => Container(
                                                  width:
                                                      MediaQuery.of(
                                                        context,
                                                      ).size.width *
                                                      0.28,
                                                  height: 140,
                                                  decoration: ShapeDecoration(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(
                                                              8.0,
                                                            ),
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
                                                        alignment:
                                                            Alignment.topRight,
                                                        child: CustomInkWell(
                                                          onTap: () {
                                                            controller
                                                                    .pickedImageIndex
                                                                    .value =
                                                                index; // IMPORTANT!!!!
                                                            controller.update();
                                                            controller
                                                                .replaceOrRemovePhotoBottomSheet(
                                                                  context:
                                                                      context,
                                                                );

                                                            // log("11111");
                                                            controller.update();
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.all(
                                                                  8.0,
                                                                ),
                                                            child: Container(
                                                              width: 24,
                                                              height: 24,
                                                              decoration: ShapeDecoration(
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadiusGeometry.all(
                                                                        Radius.circular(
                                                                          8,
                                                                        ),
                                                                      ),
                                                                ),
                                                                color: Colors
                                                                    .black
                                                                    .withValues(
                                                                      alpha:
                                                                          0.2,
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
                                                          child: Center(
                                                            child: Container(
                                                              height: 24,
                                                              decoration: ShapeDecoration(
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadiusGeometry.all(
                                                                        Radius.circular(
                                                                          4,
                                                                        ),
                                                                      ),
                                                                ),
                                                                color: customColors
                                                                    .onBoardTitleColor,
                                                              ),
                                                              padding:
                                                                  const EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        12,
                                                                    vertical: 4,
                                                                  ),
                                                              child: CustomBaseTextWidget(
                                                                title:
                                                                    AppConstants
                                                                        .mainText
                                                                        .tr,
                                                                titleColor:
                                                                    customColors
                                                                        .toggleColor,
                                                                fontSize: 10,
                                                                fontFamily:
                                                                    FontConstant
                                                                        .archivoMedium,
                                                                height: 1.6,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                // placeholder: (context, url) => Container(
                                                //   width: MediaQuery.of(context).size.width * 0.28,
                                                //   height: 140,
                                                //   decoration: ShapeDecoration(
                                                //     shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(8.0))),
                                                //     color: customColors.customTextFieldActiveFilledColor!,
                                                //   ),
                                                //   child: Stack(
                                                //     children: [
                                                //       Positioned(child: Container(color: Colors.white.withValues(alpha: 0.2))),
                                                //       Center(child: CircularProgressIndicator()),
                                                //     ],
                                                //   ),
                                                // ),
                                                placeholder: (context, url) =>
                                                    Shimmer.fromColors(
                                                      baseColor: customColors
                                                          .customTextFieldActiveFilledColor!,
                                                      highlightColor: Colors
                                                          .white
                                                          .withValues(
                                                            alpha: 0.1,
                                                          ),
                                                      child: Container(
                                                        width:
                                                            MediaQuery.of(
                                                              context,
                                                            ).size.width *
                                                            0.28,
                                                        height: 140,
                                                        decoration: ShapeDecoration(
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.all(
                                                                  Radius.circular(
                                                                    8.0,
                                                                  ),
                                                                ),
                                                          ),
                                                          color: customColors
                                                              .warningColor!,
                                                        ),
                                                      ),
                                                    ),
                                                errorWidget:
                                                    (
                                                      context,
                                                      url,
                                                      error,
                                                    ) => Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    ),
                                              )
                                            : Container(
                                                width:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.width *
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
                                                  image: DecorationImage(
                                                    image: FileImage(
                                                      File(imagePath),
                                                    ),
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                child: Stack(
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          Alignment.topRight,
                                                      child: CustomInkWell(
                                                        onTap: () {
                                                          // controller.pickedImageIndex.value = index;
                                                          // controller.update();
                                                          //
                                                          // controller.imagePathList.replaceRange(
                                                          //   controller.pickedImageIndex.value,
                                                          //   controller.pickedImageIndex.value + 1,
                                                          //   [""],
                                                          // );
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                8.0,
                                                              ),
                                                          child: Container(
                                                            width: 24,
                                                            height: 24,
                                                            decoration: ShapeDecoration(
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadiusGeometry.all(
                                                                      Radius.circular(
                                                                        8,
                                                                      ),
                                                                    ),
                                                              ),
                                                              color: Colors
                                                                  .black
                                                                  .withValues(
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
                                                                    Radius.circular(
                                                                      4,
                                                                    ),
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
                                                            title: AppConstants
                                                                .mainText
                                                                .tr,
                                                            titleColor:
                                                                customColors
                                                                    .toggleColor,
                                                            fontSize: 10,
                                                            fontFamily:
                                                                FontConstant
                                                                    .archivoMedium,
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

                            // GridView.builder(
                            //   shrinkWrap: true,
                            //   itemCount: data.photosUrl?.length ?? 0,
                            //   padding: EdgeInsets.zero,
                            //   physics: NeverScrollableScrollPhysics(),
                            //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            //     crossAxisCount: 3,
                            //     crossAxisSpacing: 8,
                            //     mainAxisSpacing: 8,
                            //     childAspectRatio: 0.82,
                            //   ),
                            //   itemBuilder: (context, index) {
                            //     // return Container(height: 20, width: 20,color: Colors.red,);
                            //
                            //     return ClipRRect(
                            //       borderRadius: BorderRadius.circular(8),
                            //       child: Stack(
                            //         children: [
                            //           Positioned.fill(child: Image.network(data.photosUrl?[index] ?? '', fit: BoxFit.cover)),
                            //
                            //           Positioned(
                            //             right: 6,
                            //             top: 6,
                            //             child: CommonGlassContainer(
                            //               width: 24,
                            //               height: 24,
                            //               radius: 8,
                            //               blur: 10,
                            //               padding: const EdgeInsets.all(4),
                            //
                            //               // IMPORTANT
                            //               child: SvgPicture.asset(ImageConstants.closeWhiteIcon, fit: BoxFit.contain),
                            //             ),
                            //           ),
                            //         ],
                            //       ),
                            //     );
                            //   },
                            // ),
                            SizedBox(height: 16),

                            NehoInfoSectionTile(
                              title: AppConstants.hobbies.tr,
                              items:
                                  // controller.profile.value?.hobbies??[],
                                  data.interests ?? [],
                              onEditTap: () {
                                Get.toNamed(
                                  RoutesConstants.hobbiesInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.hobbies.tr,
                                    "selected": data.interests,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.interests = userData.interests;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                            ),
                            SizedBox(height: 16),
                            NehoInfoSectionTile(
                              title: AppConstants.qualitiesValue.tr,
                              items: data.valuesInPerson ?? [],
                              onEditTap: () {
                                Get.toNamed(
                                  RoutesConstants.qualitiesInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.qualitiesValue.tr,
                                    "selected": data.valuesInPerson,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.valuesInPerson =
                                          userData.valuesInPerson;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                            ),
                            SizedBox(height: 16),
                            NehoInfoSectionTile(
                              title: AppConstants.language.tr,
                              items: data.language ?? [],
                              onEditTap: () {
                                Get.toNamed(
                                  RoutesConstants.languageInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.language.tr,
                                    "selected": data.language,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.language = userData.language;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                            ),
                            SizedBox(height: 16),
                            CustomBaseTextWidget(
                              title: AppConstants.bio.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoMedium,
                              fontSize: 18,
                            ),
                            CustomBaseTextWidget(
                              title: AppConstants.bioSubtitle.tr,
                              titleColor: customColors.onBoardDescColor,
                              fontFamily: FontConstant.archivoRegular,
                              fontSize: 14,
                            ),
                            SizedBox(height: 16),
                            CommonGlassContainer2(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextField(
                                    maxLines: 4,
                                    readOnly: true,
                                    controller: controller.bio,
                                    decoration: InputDecoration(
                                      hintText: AppConstants.bioPlaceholder.tr,
                                      hintStyle: TextStyle(
                                        color: customColors.onBoardDescColor,
                                        fontFamily: FontConstant.archivoRegular,
                                        fontSize: 16,
                                      ),
                                      border: InputBorder.none,
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  InkWell(
                                    onTap: () {
                                      Get.toNamed(
                                        RoutesConstants.bioInnerFlowScreen,
                                        arguments: {
                                          "user_profile": controller
                                              .getProfileDataResponseModel
                                              ?.user,
                                        },
                                      )?.then((value) {
                                        if (context.mounted) {
                                          log(
                                            "User profile bio value ==> $value",
                                          );

                                          if (value != null) {
                                            UserDataModel userData = value;
                                            data.bio = userData.bio;
                                            controller.bio.text =
                                                userData.bio ?? "";
                                            log(
                                              "User profile bio value ==> ${controller.bio.text}",
                                            );
                                            controller.update();
                                          }
                                        }
                                      });
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        CustomBaseTextWidget(
                                          title: controller.bio.text.isEmpty
                                              ? AppConstants.add.tr
                                              : AppConstants.edit.tr,
                                          titleColor:
                                              customColors.onBoardTitleColor,
                                          fontFamily:
                                              FontConstant.archivoMedium,
                                          fontSize: 14,
                                        ),

                                        GestureDetector(
                                          onTap: () {},
                                          child: SvgPicture.asset(
                                            ImageConstants.nextIcon,
                                            colorFilter: ColorFilter.mode(
                                              customColors.onBoardTitleColor!,
                                              BlendMode.srcIn,
                                            ),
                                          ).paddingSymmetric(horizontal: 15),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomBaseTextWidget(
                                  title: AppConstants.openingMove.tr,
                                  titleColor: customColors.onBoardTitleColor,
                                  fontFamily: FontConstant.archivoMedium,
                                  fontSize: 18,
                                ),
                                CustomBaseTextWidget(
                                  title: AppConstants.openingMoveSubtitle.tr,
                                  titleColor: customColors.onBoardDescColor,
                                  fontFamily: FontConstant.archivoRegular,
                                  fontSize: 14,
                                ),
                                SizedBox(height: 16),
                                NehoCustomGlassContainer(
                                  width: double.infinity,
                                  glassPadding: const EdgeInsets.all(16),
                                  borderRadius: 16,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextField(
                                        maxLines: 2,
                                        readOnly: true,
                                        controller: controller.openingMove,
                                        decoration: InputDecoration(
                                          hintText: AppConstants
                                              .openingMovePlaceholder
                                              .tr,
                                          hintStyle: TextStyle(
                                            color:
                                                customColors.onBoardDescColor,
                                            fontFamily:
                                                FontConstant.archivoRegular,
                                            fontSize: 16,
                                          ),
                                          border: InputBorder.none,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      InkWell(
                                        onTap: () {
                                          Get.toNamed(
                                            RoutesConstants
                                                .openingMoveInnerFlowScreen,
                                            arguments: {
                                              "title":
                                                  AppConstants.openingMove.tr,
                                              "selected": controller
                                                  .afterAPIGetProfileDataResponseModel
                                                  .value
                                                  .user
                                                  ?.preferredOpening,
                                            },
                                          )?.then((value) {
                                            if (context.mounted) {
                                              // if (value == true) {
                                              //   controller.getProfileDataAPI(context: context);
                                              // }
                                              if (value != null) {
                                                UserDataModel userData = value;
                                                data.preferredOpening =
                                                    userData.preferredOpening;
                                                controller.openingMove.text =
                                                    userData
                                                        .preferredOpening!
                                                        .tr;

                                                controller.update();
                                              }
                                            }
                                          });
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            CustomBaseTextWidget(
                                              title:
                                                  controller
                                                      .openingMove
                                                      .text
                                                      .isEmpty
                                                  ? AppConstants.add.tr
                                                  : AppConstants.edit.tr,
                                              titleColor: customColors
                                                  .onBoardTitleColor,
                                              fontFamily:
                                                  FontConstant.archivoMedium,
                                              fontSize: 14,
                                            ),

                                            GestureDetector(
                                              onTap: () {},
                                              child: SvgPicture.asset(
                                                ImageConstants.nextIcon,
                                                colorFilter: ColorFilter.mode(
                                                  customColors
                                                      .onBoardTitleColor!,
                                                  BlendMode.srcIn,
                                                ),
                                              ).paddingSymmetric(horizontal: 15),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 16),
                              ],
                            ),

                            CustomBaseTextWidget(
                              title: AppConstants.about.tr,
                              titleColor: customColors.onBoardTitleColor,
                              fontFamily: FontConstant.archivoMedium,
                              fontSize: 18,
                            ),
                            SizedBox(height: 16),
                            NehoProfileRowTile(
                              title: AppConstants.gender.tr,
                              subtitle: data.gender!.tr,
                              // from API
                              leadingIcon: ImageConstants.genderIcon,
                              leadingIconColor: data.gender != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.genderInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.gender.tr,
                                    "selected": data.gender,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.gender = userData.gender;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.height.tr,
                              subtitle: data.height ?? AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.heightIcon,
                              leadingIconColor: data.height != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.heightInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.height.tr,
                                    "selected": data.height,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.height = userData.height;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.exercise.tr,
                              subtitle:
                                  data.lifestyle != null &&
                                      data.lifestyle!.workout != null
                                  ? data.lifestyle?.workout!.tr
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.exerciseIcon,
                              leadingIconColor:
                                  data.lifestyle != null &&
                                      data.lifestyle!.workout != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.exerciseInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.exercise.tr,
                                    "selected": data.lifestyle?.workout,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }

                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.lifestyle = userData.lifestyle;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.drinking.tr,
                              subtitle:
                                  data.lifestyle != null &&
                                      data.lifestyle!.drinking != null
                                  ? data.lifestyle?.drinking!.tr
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.drinkingIcon,
                              leadingIconColor:
                                  data.lifestyle != null &&
                                      data.lifestyle!.drinking != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.drinkingInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.drinking.tr,
                                    "selected": data.lifestyle?.drinking,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.lifestyle = userData.lifestyle;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.smoking.tr,
                              subtitle:
                                  data.lifestyle != null &&
                                      data.lifestyle!.smoking != null
                                  ? data.lifestyle?.smoking!.tr
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.smokingIcon,
                              leadingIconColor:
                                  data.lifestyle != null &&
                                      data.lifestyle!.smoking != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.smokingInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.smoking.tr,
                                    "selected": data.lifestyle?.smoking,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.lifestyle = userData.lifestyle;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.lookingFor.tr,
                              subtitle: data.relationshipGoal != null
                                  ? data.relationshipGoal!
                                        .map((element) => element.tr)
                                        .join(", ")
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.lookingForIcon,
                              leadingIconColor: data.relationshipGoal != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.lookingForInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.lookingFor.tr,
                                    "selected": data.relationshipGoal,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.relationshipGoal =
                                          userData.relationshipGoal;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.kids.tr,
                              subtitle:
                                  data.family != null &&
                                      data.family!.wantKids != null
                                  ? data.family?.wantKids!.tr
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.kidsIcon,
                              leadingIconColor:
                                  data.family != null &&
                                      data.family!.wantKids != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.kidsInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.kids.tr,
                                    "selected": data.family?.wantKids,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.family = userData.family;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.haveKids.tr,
                              subtitle:
                                  data.family != null &&
                                      data.family!.haveKids != null
                                  ? data.family?.haveKids!.tr
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.haveKidsIcon,
                              leadingIconColor:
                                  data.family != null &&
                                      data.family!.haveKids != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.haveKidsInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.haveKids.tr,
                                    "selected": data.family?.haveKids,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.family = userData.family;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.starSign.tr,
                              subtitle:
                                  data.lifestyle != null &&
                                      data.lifestyle!.starSign != null
                                  ? data.lifestyle?.starSign!.tr
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.starSignIcon,
                              leadingIconColor:
                                  data.lifestyle != null &&
                                      data.lifestyle!.starSign != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.starSignInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.starSign.tr,
                                    "selected": data.lifestyle?.starSign,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.lifestyle = userData.lifestyle;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.religion.tr,
                              subtitle: data.religion!.tr,
                              // from API
                              leadingIcon: ImageConstants.religionIcon,
                              leadingIconColor: data.religion != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.religionInnerFlowScreen,
                                  arguments: {
                                    "title": AppConstants.religion.tr,
                                    "selected": data.religion ?? "Hindu",
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.religion = userData.religion;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.work.tr,
                              subtitle:
                                  data.work != null &&
                                      data.work!.workRole != null
                                  ? data.work?.workRole
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.workIcon,
                              leadingIconColor:
                                  data.work != null &&
                                      data.work!.workRole != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.workInnerFlowScreen,
                                  arguments: {
                                    "user_profile": controller
                                        .getProfileDataResponseModel
                                        ?.user,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.work = userData.work;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.education.tr,
                              subtitle:
                                  data.education != null &&
                                      data.education!.collegeName != null
                                  ? data.education?.collegeName
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.educationIcon,
                              leadingIconColor:
                                  data.education != null &&
                                      data.education!.collegeName != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.educationInnerFlowScreen,
                                  arguments: {
                                    "user_profile": controller
                                        .getProfileDataResponseModel
                                        ?.user,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.education = userData.education;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            NehoProfileRowTile(
                              title: AppConstants.location.tr,
                              subtitle:
                                  data.currentLocation != null &&
                                      data.currentLocation!.location != null
                                  ? data.currentLocation!.location
                                  : AppConstants.add.tr,
                              // from API
                              leadingIcon: ImageConstants.locationIcon,
                              leadingIconColor:
                                  data.currentLocation != null &&
                                      data.currentLocation!.location != null
                                  ? customColors.purpuleColor
                                  : customColors.onBoardTitleColor,
                              onTap: () {
                                Get.toNamed(
                                  RoutesConstants.locationInnerFlowScreen,
                                  arguments: {
                                    "user_profile": controller
                                        .getProfileDataResponseModel
                                        ?.user,
                                  },
                                )?.then((value) {
                                  if (context.mounted) {
                                    // if (value == true) {
                                    //   controller.getProfileDataAPI(context: context);
                                    // }
                                    log(
                                      "User location data ===>${data.location}",
                                    );
                                    if (value != null) {
                                      UserDataModel userData = value;
                                      data.currentLocation =
                                          userData.currentLocation;
                                      controller.update();
                                    }
                                  }
                                });
                              },
                              showTrailingIcon: true,
                            ),
                            SizedBox(height: 24),
                          ],
                        ).paddingSymmetric(horizontal: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class ProfileTileItem {
  final String title;
  final String iconPath;
  final String apiKey; // 👈 NEW: exact API key
  final bool filled;
  final VoidCallback? onTap;

  ProfileTileItem({
    required this.title,
    required this.iconPath,
    required this.apiKey,
    this.filled = false,
    this.onTap,
  });
}

//
class NehoProfileRowTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String leadingIcon;
  final VoidCallback? onTap;

  /// custom color for next icon
  final Color? leadingIconColor;

  /// NEW: hide/show next icon
  final bool showTrailingIcon;

  const NehoProfileRowTile({
    super.key,
    required this.title,
    required this.leadingIcon,
    this.subtitle,
    this.onTap,
    this.leadingIconColor,
    this.showTrailingIcon = true, // default: show
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          NehoCustomGlassEffectButton(
            onTap: onTap ?? () {},
            imagePath: leadingIcon,
            iconColor: leadingIconColor,
            borderRadius: 8,
          ).paddingOnly(right: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomBaseTextWidget(
                title: title,
                titleColor: customColors.onBoardTitleColor,
                fontFamily: FontConstant.archivoMedium,
                fontSize: 16,
              ),
              subtitle != null
                  ? SizedBox(
                      width: MediaQuery.of(context).size.width / 100 * 55,
                      child: CustomBaseTextWidget(
                        maxLine: 1,
                        title: subtitle!,
                        titleColor: customColors.onBoardTitleColor,
                        fontFamily: FontConstant.archivoRegular,
                        fontSize: 12,
                      ),
                    )
                  : const SizedBox(),
            ],
          ),

          Spacer(),

          /// SHOW/HIDE TRAILING ICON
          if (showTrailingIcon)
            SvgPicture.asset(
              ImageConstants.nextIcon,
              colorFilter: ColorFilter.mode(
                customColors.onBoardTitleColor!,
                BlendMode.srcIn,
              ),
              // colorFilter: leadingIconColor != null
              //     ? ColorFilter.mode(leadingIconColor!, BlendMode.srcIn)
              //     : null,
            ).paddingSymmetric(horizontal: 15),
        ],
      ).paddingSymmetric(vertical: 12),
    );
  }
}

class NehoInfoSectionTile extends StatelessWidget {
  final String title;
  final List<String> items;
  final VoidCallback? onEditTap;

  const NehoInfoSectionTile({
    super.key,
    required this.title,
    required this.items,
    this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return NehoCustomGlassContainer(
      width: double.infinity,
      glassPadding: const EdgeInsets.all(16),
      borderRadius: 16,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE
          CustomBaseTextWidget(
            title: title,
            titleColor: customColors.onBoardTitleColor,
            fontFamily: FontConstant.archivoMedium,
            fontSize: 18,
          ),

          const SizedBox(height: 12),

          /// LIST OF TAGS (WRAP)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) {
              return NehoCustomGlassContainer(
                containerText: item.tr,
                matching: true,
              );
            }).toList(),
          ),

          const SizedBox(height: 12),

          /// EDIT BUTTON ROW
          InkWell(
            onTap: onEditTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomBaseTextWidget(
                  title: AppConstants.edit.tr,
                  titleColor: customColors.onBoardTitleColor,
                  fontFamily: FontConstant.archivoMedium,
                  fontSize: 14,
                ),

                GestureDetector(
                  onTap: onEditTap,
                  child: SvgPicture.asset(
                    ImageConstants.nextIcon,
                    colorFilter: ColorFilter.mode(
                      customColors.onBoardTitleColor!,
                      BlendMode.srcIn,
                    ),
                  ).paddingSymmetric(horizontal: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
