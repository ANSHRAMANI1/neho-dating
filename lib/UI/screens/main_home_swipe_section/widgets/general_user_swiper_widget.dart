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
import 'package:shimmer/shimmer.dart';

class GeneralUserSwiperWidget extends StatelessWidget {
  final MatchedUserModel matchedUserModel;

  const GeneralUserSwiperWidget({super.key, required this.matchedUserModel});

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
                controller:
                mainHomeSwipeController.cardStackSwiperController.value,
                cardsCount: mainHomeSwipeController.matchedUserModelList.length,
                threshold: 50,
                isLoop: false,
                onSwipe:(previousIndex, currentIndex, direction) async {
                  return mainHomeSwipeController.onSwipe(previousIndex,currentIndex,direction);

                } ,

                //     (p, direction){
                //   mainHomeSwipeController.onSwipe()
                //   controller.loadMainData(context: Get.context!, scoreType: '');
                // },
                onUndo: mainHomeSwipeController.onUndo,
                backCardScale: 1,
                backCardAngle: 0,
                onSwipeDirectionChange: (horizontal, vertical) {
                  if (horizontal.name == "right") {
                    mainHomeSwipeController.swipingRight.value = true;
                    mainHomeSwipeController.swipingLeft.value = false;
                    mainHomeSwipeController.update();
                  }
                  if (horizontal.name == "left") {
                    mainHomeSwipeController.swipingLeft.value = true;
                    mainHomeSwipeController.swipingRight.value = false;
                    mainHomeSwipeController.update();
                  }

                  if (horizontal.name == "none") {
                    mainHomeSwipeController.swipingLeft.value = false;
                    mainHomeSwipeController.swipingRight.value = false;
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
                  return matchedUserModel.photosUrl != null && matchedUserModel.photosUrl!.isNotEmpty ?  CachedNetworkImage(
                    key: ValueKey(matchedUserModel.photosUrl!.first),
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
                                .swipingRight
                                .value ||
                                mainHomeSwipeController
                                    .swipingLeft
                                    .value) &&
                                mainHomeSwipeController
                                    .generalCurrentIndex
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
                                .swipingLeft
                                .value ||
                                mainHomeSwipeController
                                    .swipingRight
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
                                                    .withValues(alpha: 0.1),
                                                blur: 10,
                                                borderColor: Colors.white
                                                    .withValues(alpha: 0.1),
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
                                                          Expanded(
                                                            child: Column(
                                                              mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                              children: [
                                                                FittedBox(
                                                                  fit: BoxFit
                                                                      .scaleDown,
                                                                  child: CustomBaseTextWidget(
                                                                    title: AppConstants
                                                                        .whatBringsTogeText
                                                                        .tr,
                                                                    titleColor:
                                                                    Colors.white,
                                                                    fontSize:
                                                                    10,
                                                                    fontFamily:
                                                                    FontConstant.archivoLight,
                                                                    height:
                                                                    1.4,
                                                                  ),
                                                                ),
                                                                FittedBox(
                                                                  fit: BoxFit
                                                                      .scaleDown,
                                                                  child: CustomBaseTextWidget(
                                                                    title:
                                                                    matchedUserModel.commonFields!.commonInterests !=
                                                                        null &&
                                                                        matchedUserModel.commonFields!.commonInterests!.isNotEmpty
                                                                        ? "${matchedUserModel.commonFields!.commonInterests!.first.tr.tr} ${matchedUserModel.commonFields!.commonInterests!.first.tr}"
                                                                        : " 📷 Photography",
                                                                    titleColor:
                                                                    Colors.white,
                                                                    fontSize:
                                                                    12,
                                                                    fontFamily:
                                                                    FontConstant.archivoExtraBold,
                                                                    height:
                                                                    1,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 8),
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
                                                    .withValues(alpha: 0.1),
                                                blur: 10,
                                                borderColor: Colors.white
                                                    .withValues(alpha: 0.1),
                                                borderRadius:
                                                BorderRadius.all(
                                                  Radius.circular(16),
                                                ),
                                                padding:
                                                const EdgeInsets.all(
                                                  10.0,
                                                ),
                                                child: SvgPicture.asset(
                                                  ImageConstants.energyIcon,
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
                                .swipingRight
                                .value &&
                                mainHomeSwipeController
                                    .generalCurrentIndex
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
                            mainHomeSwipeController.swipingLeft.value &&
                                mainHomeSwipeController
                                    .generalCurrentIndex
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
                                .swipingRight
                                .value &&
                                mainHomeSwipeController
                                    .generalCurrentIndex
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
                            mainHomeSwipeController.swipingLeft.value &&
                                mainHomeSwipeController
                                    .generalCurrentIndex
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
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor:
                      customColors.customTextFieldActiveFilledColor!,
                      highlightColor: Colors.white.withValues(alpha: 0.1),
                      child: Container(
                        width: double.infinity,
                        height: MediaQuery.of(context).size.width * 1.1,
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                          color: customColors.warningColor!,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) =>
                        PlaceHolderPhotoWidget(),
                  ) : Container();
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
                      matchedUserModel.lifestyle != null  && matchedUserModel.lifestyle!.starSign != null ?
                      NehoCustomGlassContainer(
                        containerText:
                        "${matchedUserModel.lifestyle!.starSign!.tr.tr} ${matchedUserModel.lifestyle!.starSign!.tr}",
                      ) :Container(),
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
