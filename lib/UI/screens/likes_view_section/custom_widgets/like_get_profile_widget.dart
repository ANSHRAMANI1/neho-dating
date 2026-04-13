import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/properties/allowed_swipe_direction.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/typedefs.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/widgets/card_stack_swiper.dart';
import 'package:neho_app/UI/screens/likes_view_section/likes_view_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/models/responses/get_you_like_model.dart';
import 'package:shimmer/shimmer.dart';

class LikeGetProfileWidget extends StatelessWidget {
  final LikeUserModel likeUserModel;
  final bool hasPremium;
  final CardStackSwiperOnSwipe? onSwipe;
  final int currentIndex;

  const LikeGetProfileWidget({
    super.key,
    required this.likeUserModel,
    required this.hasPremium,
    required this.onSwipe, required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    if (hasPremium) {
      return GetBuilder<LikesViewController>(
        init: Get.find<LikesViewController>(),
        builder: (LikesViewController controller) {
          final customColors = Theme.of(context).extension<MyCustomColors>()!;
          return Material(
            color: customColors.brandColor,
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.43,
              height: 210,
              child: CardStackSwiper(
                controller: likeUserModel.cardStackSwiperController,
                cardsCount: 1,
                threshold: 20,
                isLoop: true,
                onSwipe: onSwipe,
                backCardScale: 0,
                backCardAngle: 0,
                onSwipeDirectionChange: (horizontal, vertical) {
                  controller.currentInteractiveIndex = currentIndex;
                  if (horizontal.name == "right") {
                    likeUserModel.swipeRight = true;
                    likeUserModel.swipeLeft = false;
                    controller.update();
                  }
                  if (horizontal.name == "left") {
                    likeUserModel.swipeLeft = true;
                    likeUserModel.swipeRight = false;
                    controller.update();
                  }
                  if (horizontal.name == "none") {
                    likeUserModel.swipeLeft = false;
                    likeUserModel.swipeRight = false;
                    controller.update();
                  }
                },
                backCardOffset: Offset(0, 0),
                allowedSwipeDirection: AllowedSwipeDirection.only(
                  left: true,
                  right: true,
                ),
                cardBuilder:
                    (
                      context,
                      index,
                      horizontalThresholdPercentage,
                      verticalThresholdPercentage,
                    ) {
                      return InkWell(
                        onTap: (){
                          Get.toNamed(RoutesConstants.otherUserProfile,arguments: {"isLikeSent":false,"profileUserId" : likeUserModel.userId});
                        },
                        child: CachedNetworkImage(
                          key: ValueKey(
                            likeUserModel.profilePicture ??
                                "${likeUserModel.name}",
                          ),
                          cacheManager:
                              CachedNetworkImageProvider.defaultCacheManager,
                          useOldImageOnUrlChange: true,
                          width: MediaQuery.of(context).size.width * 0.43,
                          height: 210,
                          imageUrl:
                              likeUserModel.profilePicture ??
                              AppConstants.demoUrl,
                          imageBuilder: (context, imageProvider) => Container(
                            width: MediaQuery.of(context).size.width * 0.43,
                            height: 210,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(12),
                                ),
                              ),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Stack(
                              children: [
                                Visibility(
                                  visible:
                                      !(likeUserModel.swipeLeft! ||
                                          likeUserModel.swipeRight!),
                                  child: Column(
                                    children: [
                                      likeUserModel.isCosmicBoosted != null &&
                                              likeUserModel.isCosmicBoosted!
                                          ? Container(
                                              padding: const EdgeInsets.symmetric(
                                                vertical: 4,
                                                horizontal: 8,
                                              ),
                                              decoration: ShapeDecoration(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadiusGeometry.vertical(
                                                        bottom: Radius.circular(
                                                          12,
                                                        ),
                                                      ),
                                                ),
                                                color: customColors.purpuleColor,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  SizedBox(
                                                    width: 20,
                                                    height: 20,
                                                    child: SvgPicture.asset(
                                                      ImageConstants.energyIcon,
                                                    ),
                                                  ),
                                                  SizedBox(width: 6),
                                                  CustomBaseTextWidget(
                                                    title: AppConstants
                                                        .cosmicBoost
                                                        .tr,
                                                    fontSize: 14,
                                                    fontFamily: FontConstant
                                                        .archivoMedium,
                                                    titleColor: Colors.white,
                                                  ),
                                                ],
                                              ),
                                            )
                                          : Container(),
                                      Expanded(child: Container()),
                                      Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(12),
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.all(
                                                  Radius.circular(12),
                                                ),
                                          ),
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.black,
                                              Colors.transparent,
                                            ],
                                            begin: Alignment.bottomCenter,
                                            end: Alignment.topCenter,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                CustomBaseTextWidget(
                                                  title: likeUserModel.name!
                                                      .split(" ")
                                                      .first
                                                      .capitalizeFirst,
                                                  titleColor: Colors.white,
                                                  fontSize: 14,
                                                  fontFamily:
                                                      FontConstant.archivoMedium,
                                                ),
                                                SizedBox(width: 4),
                                                SvgPicture.asset(
                                                  ImageConstants
                                                      .verifyWhiteBgIcon,
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 2),
                                            CustomBaseTextWidget(
                                              title: likeUserModel.age.toString(),
                                              titleColor: Colors.white,
                                              fontSize: 12,
                                              fontFamily:
                                                  FontConstant.archivoRegular,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Visibility(
                                  visible: likeUserModel.swipeRight!,
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.43,
                                      height:
                                          (300 *
                                              MediaQuery.of(context).size.width *
                                              0.43) /
                                          460,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadiusGeometry.only(
                                            bottomLeft: Radius.circular(16),
                                            bottomRight: Radius.circular(16),
                                          ),
                                        ),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            ImageConstants.likeSwipeImage,
                                          ),
                                          fit: BoxFit.fitWidth,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Visibility(
                                  visible: likeUserModel.swipeLeft!,
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.43,
                                      height:
                                          (300 *
                                              MediaQuery.of(context).size.width *
                                              0.43) /
                                          460,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadiusGeometry.only(
                                            bottomLeft: Radius.circular(16),
                                            bottomRight: Radius.circular(16),
                                          ),
                                        ),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            ImageConstants.nopeSwipeImage,
                                          ),
                                          fit: BoxFit.fitWidth,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Visibility(
                                  visible: likeUserModel.swipeRight!,
                                  child: Align(
                                    alignment: Alignment.topCenter,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 30.0),
                                      child: Image.asset(
                                        ImageConstants.likeTextImage,
                                        width:
                                            MediaQuery.of(context).size.width *
                                            0.18,
                                      ),
                                    ),
                                  ),
                                ),
                                Visibility(
                                  visible: likeUserModel.swipeLeft!,
                                  child: Align(
                                    alignment: Alignment.topCenter,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 30.0),
                                      child: Image.asset(
                                        ImageConstants.nopeTextImage,
                                        width:
                                            MediaQuery.of(context).size.width *
                                            0.18,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          placeholder: (context, url) => Shimmer.fromColors(
                            baseColor: customColors.customTextFieldActiveFilledColor!,
                            highlightColor: Colors.white.withValues(alpha: 0.1),
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.43,
                              height: 210,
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
                              width: MediaQuery.of(context).size.width * 0.43,
                              height: 210,
                              decoration: ShapeDecoration(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                                ),
                                color: customColors.warningColor!,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
              ),
            ),
          );
        },
      );
    } else {
      return CachedNetworkImage(
        key: ValueKey(likeUserModel.profilePicture ?? "${likeUserModel.name}"),
        cacheManager: CachedNetworkImageProvider.defaultCacheManager,
        useOldImageOnUrlChange: true,
        width: MediaQuery.of(context).size.width * 0.43,
        height: 210,
        imageUrl: likeUserModel.profilePicture ?? AppConstants.demoUrl,
        imageBuilder: (context, imageProvider) => Container(
          width: MediaQuery.of(context).size.width * 0.43,
          height: 210,
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
            ),
            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  likeUserModel.isCosmicBoosted != null &&
                          likeUserModel.isCosmicBoosted!
                      ? Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 8,
                          ),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.vertical(
                                bottom: Radius.circular(12),
                              ),
                            ),
                            color: customColors.purpuleColor,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 20,
                                height: 20,
                                child: SvgPicture.asset(
                                  ImageConstants.energyIcon,
                                ),
                              ),
                              SizedBox(width: 6),
                              CustomBaseTextWidget(
                                title: AppConstants.cosmicBoost.tr,
                                fontSize: 14,
                                fontFamily: FontConstant.archivoMedium,
                                titleColor: Colors.white,
                              ),
                            ],
                          ),
                        )
                      : Container(),
                  Expanded(child: Container()),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(
                          Radius.circular(12),
                        ),
                      ),
                      gradient: LinearGradient(
                        colors: [Colors.black, Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomBaseTextWidget(
                              title: likeUserModel.name!
                                  .split(" ")
                                  .first
                                  .capitalizeFirst,
                              titleColor: Colors.white,
                              fontSize: 14,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                            SizedBox(width: 4),
                            SvgPicture.asset(ImageConstants.verifyWhiteBgIcon),
                          ],
                        ),
                        SizedBox(height: 2),
                        CustomBaseTextWidget(
                          title: likeUserModel.age.toString(),
                          titleColor: Colors.white,
                          fontSize: 12,
                          fontFamily: FontConstant.archivoRegular,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              !(hasPremium)
                  ? NehoCustomGlassContainer(
                      width: MediaQuery.of(context).size.width * 0.43,
                      height: 210,
                      glassPadding: const EdgeInsets.all(12),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Row(
                          children: [
                            GlassContainer(
                              height: 20,
                              width: 64,
                              color: Colors.white.withValues(alpha: 0.2),
                              borderColor: Colors.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.all(
                                Radius.circular(4),
                              ),
                            ),
                            SizedBox(width: 4),
                            SvgPicture.asset(ImageConstants.verifyPurpleIcon),
                          ],
                        ),
                      ),
                    )
                  : Container(),
            ],
          ),
        ),
        placeholder: (context, url) => Container(
          width: MediaQuery.of(context).size.width * 0.43,
          height: 210,
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
              side: BorderSide(color: customColors.customTextFieldBorderColor!),
            ),
          ),
          child: Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => Container(
          width: MediaQuery.of(context).size.width * 0.43,
          height: 210,
          decoration: ShapeDecoration(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
              side: BorderSide(color: customColors.customTextFieldBorderColor!),
            ),
          ),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }
  }
}
