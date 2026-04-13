import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/enums.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/properties/allowed_swipe_direction.dart';
import 'package:neho_app/UI/common_widgets/neho_swiper_src/widgets/card_stack_swiper.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_controller.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/place_holder_photo_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';

class CosmicUserSwiperWidget extends StatelessWidget {
  final MatchedUserModel matchedUserModel;
  final bool? isCosmicTip;
  final bool isOtherLikeSentProfile;

  const CosmicUserSwiperWidget({
    super.key,
    required this.matchedUserModel,
    this.isCosmicTip = false,
    this.isOtherLikeSentProfile = false,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return GetBuilder<MainHomeSwipeController>(
      init: MainHomeSwipeController(authenticationAPIRepository: Get.find()),
      builder: (MainHomeSwipeController mainHomeSwipeController) {
        return Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 0.9,
              height: MediaQuery.of(context).size.width * 1.1,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
                ),
              ),
              child: CardStackSwiper(
                controller: mainHomeSwipeController
                    .cardCosmicStackSwiperController
                    .value,
                cardsCount:
                    mainHomeSwipeController.matchedCosmicUserModelList.length,
                threshold: 50,
                isLoop: false,
                onSwipe: (int previousIndex, int? currentIndex, CardStackSwiperDirection direction,) {
                  return mainHomeSwipeController.onCosmicSwipe(previousIndex,currentIndex,direction,isCosmicTip ?? false,context);
                  },
                onUndo: mainHomeSwipeController.onUndo,
                backCardScale: 1,
                backCardAngle: 0,
                onSwipeDirectionChange: (horizontal, vertical) {
                  if (horizontal.name == "right") {
                    mainHomeSwipeController.swipingCosmicRight.value = true;
                    mainHomeSwipeController.swipingCosmicLeft.value = false;
                    mainHomeSwipeController.update();
                  }
                  if (horizontal.name == "left") {
                    mainHomeSwipeController.swipingCosmicLeft.value = true;
                    mainHomeSwipeController.swipingCosmicRight.value = false;
                    mainHomeSwipeController.update();
                  }

                  if (horizontal.name == "none") {
                    mainHomeSwipeController.swipingCosmicLeft.value = false;
                    mainHomeSwipeController.swipingCosmicRight.value = false;
                    mainHomeSwipeController.update();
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
                      return (matchedUserModel.photosUrl != null &&
                          matchedUserModel.photosUrl!.isNotEmpty &&
                          matchedUserModel.photosUrl!.first.isNotEmpty)
                          ? CachedNetworkImage(
                        key: ValueKey(matchedUserModel.photosUrl?.first ?? "common-key"),
                        useOldImageOnUrlChange: true,
                        cacheManager:
                            CachedNetworkImageProvider.defaultCacheManager,
                        width: double.infinity,
                        height: MediaQuery.of(context).size.width * 1.1,
                        imageUrl: matchedUserModel.photosUrl!.first,
                        imageBuilder: (context, imageProvider) => Container(
                          width: double.infinity,
                          height: MediaQuery.of(context).size.width * 1.1,
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.all(
                                Radius.circular(20),
                              ),
                              side: BorderSide(
                                width: 3,
                                color:
                                    (mainHomeSwipeController
                                                .swipingCosmicRight
                                                .value ||
                                            mainHomeSwipeController
                                                .swipingCosmicLeft
                                                .value) &&
                                        mainHomeSwipeController
                                                .cosmicCurrentIndex
                                                .value ==
                                            index
                                    ? Colors.white
                                    : Colors.transparent,
                              ),
                            ),
                            image: DecorationImage(
                              image: imageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Visibility(
                                visible:
                                    !(mainHomeSwipeController
                                            .swipingCosmicLeft
                                            .value ||
                                        mainHomeSwipeController
                                            .swipingCosmicRight
                                            .value),
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    width: double.infinity,
                                    height: 200,
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.transparent,
                                          Colors.black,
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ),
                                      borderRadius: BorderRadiusGeometry.only(
                                        bottomLeft: Radius.circular(16),
                                        bottomRight: Radius.circular(16),
                                      ),
                                    ),
                                    child: Stack(
                                      children: [
                                        Align(
                                          alignment: Alignment.bottomCenter,
                                          child: SizedBox(
                                            width: double.infinity,
                                            height: 48,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                if (!isOtherLikeSentProfile)
                                                  CustomInkWell(
                                                    onTap: () async {
                                                      if(mainHomeSwipeController.storedUserDataModel.complimentCount != null && mainHomeSwipeController.storedUserDataModel.complimentCount != 0){

                                                        final result = await Get.toNamed(
                                                          RoutesConstants.complimentScreen,
                                                          arguments: mainHomeSwipeController.matchedUserModelList
                                                              .elementAt(
                                                            mainHomeSwipeController
                                                                .generalCurrentIndex
                                                                .value,
                                                          ),
                                                        );
                                                        if (result != null &&
                                                            result == "comment_added") {
                                                          if (context.mounted) {
                                                            mainHomeSwipeController.showComplimentBottomSheet(
                                                              context: context,
                                                              name:
                                                              "${mainHomeSwipeController.matchedUserModelList.elementAt(mainHomeSwipeController.generalCurrentIndex.value).name}",
                                                            );
                                                          }
                                                        }
                                                        mainHomeSwipeController.storedUserDataModel.complimentCount = mainHomeSwipeController.storedUserDataModel.complimentCount! - 1;
                                                        mainHomeSwipeController.update();
                                                      }else{
                                                        Get.toNamed(RoutesConstants.complimentBoostScreen,);

                                                      }


                                                    },
                                                    child: GlassContainer(
                                                      width: 48,
                                                      height: 48,
                                                      color: Colors.white
                                                          .withValues(
                                                            alpha: 0.1,
                                                          ),
                                                      blur: 10,
                                                      borderColor: Colors.white
                                                          .withValues(
                                                            alpha: 0.1,
                                                          ),
                                                      borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(16),
                                                          ),
                                                      padding:
                                                          const EdgeInsets.all(
                                                            10.0,
                                                          ),
                                                      child: SvgPicture.asset(
                                                        ImageConstants
                                                            .chatLikeIcon,
                                                      ),
                                                    ),
                                                  ),
                                                SizedBox(width: 8),
                                                Expanded(
                                                  child: GlassContainer(
                                                    width: double.infinity,
                                                    height: 48,
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Colors.white.withValues(
                                                          alpha: 0.1,
                                                        ),
                                                        Color(
                                                          0XFFEE70FD,
                                                        ).withValues(
                                                          alpha: 0.1,
                                                        ),
                                                      ],
                                                    ),
                                                    blur: 10,
                                                    borderColor: Colors.white
                                                        .withValues(alpha: 0.1),
                                                    borderRadius:
                                                        BorderRadius.all(
                                                          Radius.circular(16),
                                                        ),
                                                    child: Stack(
                                                      children: [
                                                        Positioned(
                                                          left: -24,
                                                          top: -10,
                                                          child: Image.asset(
                                                            ImageConstants
                                                                .astrologyChakra,
                                                            width: 64,
                                                            height: 64,
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 8.0,
                                                                horizontal: 12,
                                                              ),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .center,
                                                            children: [
                                                              SizedBox(
                                                                width: 60,
                                                                height: 30,
                                                                child: Stack(
                                                                  children: [
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start,
                                                                      children: [
                                                                        Transform.rotate(
                                                                          angle:
                                                                              6,
                                                                          child: Container(
                                                                            width:
                                                                                28,
                                                                            height:
                                                                                28,
                                                                            decoration: ShapeDecoration(
                                                                              shape: RoundedRectangleBorder(
                                                                                borderRadius: BorderRadiusGeometry.all(
                                                                                  Radius.circular(
                                                                                    8,
                                                                                  ),
                                                                                ),
                                                                                side: BorderSide(
                                                                                  color: Colors.white,
                                                                                ),
                                                                              ),
                                                                              image: DecorationImage(
                                                                                image: NetworkImage(
                                                                                  matchedUserModel.photosUrl!.first,
                                                                                ),
                                                                                fit: BoxFit.cover,
                                                                                alignment: Alignment.topCenter,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              1,
                                                                        ),
                                                                        Transform.rotate(
                                                                          angle:
                                                                              -6,
                                                                          child: Container(
                                                                            width:
                                                                                28,
                                                                            height:
                                                                                28,
                                                                            decoration: ShapeDecoration(
                                                                              shape: RoundedRectangleBorder(
                                                                                borderRadius: BorderRadiusGeometry.all(
                                                                                  Radius.circular(
                                                                                    8,
                                                                                  ),
                                                                                ),
                                                                                side: BorderSide(
                                                                                  color: Colors.white,
                                                                                ),
                                                                              ),
                                                                              image: DecorationImage(
                                                                                image: NetworkImage(
                                                                                  mainHomeSwipeController.storedUserDataModel.photosUrl!.first,
                                                                                ),
                                                                                fit: BoxFit.cover,
                                                                                alignment: Alignment.topCenter,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    Align(
                                                                      alignment:
                                                                          Alignment
                                                                              .center,
                                                                      child: Container(
                                                                        width:
                                                                            16,
                                                                        height:
                                                                            16,
                                                                        decoration: BoxDecoration(
                                                                          color: Color(
                                                                            0XFF262626,
                                                                          ),
                                                                          shape:
                                                                              BoxShape.circle,
                                                                          border: Border.all(
                                                                            color:
                                                                                Colors.white,
                                                                          ),
                                                                        ),
                                                                        child: Center(
                                                                          child: Padding(
                                                                            padding: const EdgeInsets.all(
                                                                              2.0,
                                                                            ),
                                                                            child: SvgPicture.asset(
                                                                              ImageConstants.heartIcon,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  CustomBaseTextWidget(
                                                                    title:
                                                                        "${matchedUserModel.cosmicScore!.toInt()}%",
                                                                    titleColor:
                                                                        Colors
                                                                            .white,
                                                                    fontSize:
                                                                        16,
                                                                    fontFamily:
                                                                        FontConstant
                                                                            .archivoExtraBold,
                                                                    height: 1,
                                                                  ),
                                                                  CustomBaseTextWidget(
                                                                    title: AppConstants
                                                                        .matchText
                                                                        .tr,
                                                                    titleColor:
                                                                        Colors
                                                                            .white,
                                                                    fontSize:
                                                                        10,
                                                                    fontFamily:
                                                                        FontConstant
                                                                            .archivoLight,
                                                                    height: 1,
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 8),
                                                if (!isOtherLikeSentProfile)
                                                  CustomInkWell(
                                                    onTap: () async {
                                                      if(mainHomeSwipeController.storedUserDataModel.boostCount != null && mainHomeSwipeController.storedUserDataModel.boostCount != 0){
                                                        await mainHomeSwipeController.scrollController.value
                                                            .animateTo(
                                                          0,
                                                          duration: Duration(milliseconds: 500),
                                                          curve: Curves.easeInOut,
                                                        );
                                                        mainHomeSwipeController.cardStackSwiperController.value
                                                            .swipe(CardStackSwiperDirection.top);
                                                        mainHomeSwipeController.storedUserDataModel.boostCount = mainHomeSwipeController.storedUserDataModel.boostCount! - 1;
                                                        mainHomeSwipeController.update();
                                                      }else{
                                                        Get.toNamed(RoutesConstants.cosmicBoostScreen,);
                                                      }

                                                    },
                                                    child: GlassContainer(
                                                      width: 48,
                                                      height: 48,
                                                      color: Colors.white
                                                          .withValues(
                                                            alpha: 0.1,
                                                          ),
                                                      blur: 10,
                                                      borderColor: Colors.white
                                                          .withValues(
                                                            alpha: 0.1,
                                                          ),
                                                      borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(16),
                                                          ),
                                                      padding:
                                                          const EdgeInsets.all(
                                                            10.0,
                                                          ),
                                                      child: SvgPicture.asset(
                                                        ImageConstants
                                                            .energyIcon,
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible:
                                    mainHomeSwipeController
                                        .swipingCosmicRight
                                        .value &&
                                    mainHomeSwipeController
                                            .cosmicCurrentIndex
                                            .value ==
                                        index,
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.9,
                                    height:
                                        (300 *
                                            MediaQuery.of(context).size.width *
                                            0.9) /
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
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible:
                                    mainHomeSwipeController
                                        .swipingCosmicLeft
                                        .value &&
                                    mainHomeSwipeController
                                            .cosmicCurrentIndex
                                            .value ==
                                        index,
                                child: Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.9,
                                    height:
                                        (300 *
                                            MediaQuery.of(context).size.width *
                                            0.9) /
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
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible:
                                    mainHomeSwipeController
                                        .swipingCosmicRight
                                        .value &&
                                    mainHomeSwipeController
                                            .cosmicCurrentIndex
                                            .value ==
                                        index,
                                child: Align(
                                  alignment: Alignment.topCenter,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 60.0),
                                    child: Image.asset(
                                      ImageConstants.likeTextImage,
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.4,
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible:
                                    mainHomeSwipeController
                                        .swipingCosmicLeft
                                        .value &&
                                    mainHomeSwipeController
                                            .cosmicCurrentIndex
                                            .value ==
                                        index,
                                child: Align(
                                  alignment: Alignment.topCenter,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 60.0),
                                    child: Image.asset(
                                      ImageConstants.nopeTextImage,
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.4,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        placeholder: (context, url) => PlaceHolderPhotoWidget(),
                        errorWidget: (context, url, error) =>
                            PlaceHolderPhotoWidget(),
                      ) :Container(
                        width: double.infinity,
                        height: MediaQuery.of(context).size.width * 1.1,
                        decoration: BoxDecoration(color: customColors.customTextFieldActiveFilledColor,borderRadius: BorderRadius.circular(16)),
                        child: Icon(Icons.person, size: 50,color: customColors.customTextFieldBorderColor,),
                      ).paddingOnly(bottom: 16);
                    },
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomBaseTextWidget(
                        title:
                            "${matchedUserModel.name!}, ${matchedUserModel.age ?? ""}",
                        titleColor: customColors.onBoardTitleColor,
                        fontSize: 24,
                        fontFamily: FontConstant.archivoMedium,
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(ImageConstants.verifyBlueIcon),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      NehoCustomGlassContainer(
                        containerText: "📍 ${matchedUserModel.placeOfBirth}",
                      ),
                      ...(matchedUserModel.commonFields != null &&
                              matchedUserModel.commonFields!.commonInterests !=
                                  null &&
                              matchedUserModel
                                  .commonFields!
                                  .commonInterests!
                                  .isNotEmpty
                          ? matchedUserModel.commonFields!.commonInterests!.map(
                              (interest) => NehoCustomGlassContainer(
                                containerText:
                                    "${interest.tr.tr} ${interest.tr}",
                              ),
                            )
                          : [Container()]),
                      NehoCustomGlassContainer(
                        containerText:
                            "${matchedUserModel.lifestyle?.starSign?.tr.tr??''} ${matchedUserModel.lifestyle?.starSign?.tr??''}",
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
