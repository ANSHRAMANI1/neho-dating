import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/UI/screens/daily_cosmic_tip_section/custom_widgets/cosmic_today_tip_widget.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/cosmic_user_swiper_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/daily_cosmic_tip_section/daily_cosmic_tip_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';
import 'package:shimmer/shimmer.dart';

class DailyCosmicTipScreen extends GetView<DailyCosmicTipController> {
  const DailyCosmicTipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DailyCosmicTipController>(
      init: DailyCosmicTipController(authenticationAPIRepository: Get.find()),
      builder: (DailyCosmicTipController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Container(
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
          child: Column(
            children: [
              Container(height: MediaQuery.of(context).padding.top),
              Container(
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
                    /*Row(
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
                          onTap: () {},
                          imagePath: ImageConstants.filterIcon,
                        ),
                      ],
                    ),*/
                  ],
                ),
              ),
              Expanded(
                child: controller.apiLoader.value
                    ? SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Shimmer.fromColors(
                      baseColor: customColors.customTextFieldActiveFilledColor!,
                      highlightColor: Colors.white.withValues(alpha: 0.1),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 188,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(16.0)),
                              ),
                              color: customColors.warningColor!,
                            ),
                          ),
                          SizedBox(height: 8,),
                          Container(
                            width: MediaQuery.of(context).size.width - 120,
                            height: 24,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(16.0)),
                              ),
                              color: customColors.warningColor!,
                            ),
                          ),
                          SizedBox(height: 8,),
                          Container(
                            width: double.infinity,
                            height: 320,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(16.0)),
                              ),
                              color: customColors.warningColor!,
                            ),
                          ),
                          SizedBox(height: 8,),
                          Container(
                            width: MediaQuery.of(context).size.width - 120,
                            height: 24,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(16.0)),
                              ),
                              color: customColors.warningColor!,
                            ),
                          ),
                          SizedBox(height: 8,),
                          Container(
                            width: MediaQuery.of(context).size.width - 120,
                            height: 44,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(16.0)),
                              ),
                              color: customColors.warningColor!,
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),
                )
                    : SingleChildScrollView(
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                ),
                                child: CosmicTodayTipWidget(
                                  cosmicTip: controller.cosmicTipModel.value,
                                ),
                              ),
                              SizedBox(height: 16),
                              Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16.0,
                                          ),
                                          child: (controller.matchedUserModelList == null) ? SizedBox(
                                            height: 360,
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Center(
                                                  child: SvgPicture.asset(
                                                    ImageConstants.cosmicEmpty,
                                                    height: 83,
                                                    width: 86,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                                                  child: CustomBaseTextWidget(
                                                    title: AppConstants.caughtUpBest.tr,
                                                    titleColor: customColors.onBoardTitleColor,
                                                    fontSize: 24,
                                                    fontFamily: FontConstant.archivoSemiBold,
                                                    titleTextAlign: TextAlign.center,
                                                  ),
                                                ),
                                                CustomBaseTextWidget(
                                                  title: controller.recommendationUserModelList.isNotEmpty ? AppConstants.caughtUpBestDesc.tr: AppConstants.caughtUpBestDescSort.tr,
                                                  titleColor: customColors.onBoardDescColor,
                                                  fontSize: 16,
                                                  titleTextAlign: TextAlign.center,
                                                  fontFamily: FontConstant.archivoRegular,
                                                ),
                                                // Spacer(),
                                              ],
                                            ),
                                          ): Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CustomBaseTextWidget(
                                                title: AppConstants
                                                    .todayBestCosmicMatchText
                                                    .tr,
                                                fontSize: 20.0,
                                                fontFamily: FontConstant
                                                    .archivoSemiBold,
                                                titleColor: customColors
                                                    .onBoardTitleColor,
                                              ),
                                              SizedBox(height: 16),
                                              CosmicUserSwiperWidget(
                                                matchedUserModel: controller.matchedUserModelList!.value,
                                                isCosmicTip: true,
                                              ),
                                            ],
                                          ),
                                        ),
                                        if(controller.recommendationUserModelList.isNotEmpty)
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 16.0,
                                              ),
                                              child: CustomBaseTextWidget(
                                                title: AppConstants
                                                    .otherRecommendationText
                                                    .tr,
                                                fontSize: 20.0,
                                                fontFamily:
                                                    FontConstant.archivoSemiBold,
                                                titleColor:
                                                    customColors.onBoardTitleColor,
                                              ),
                                            ),
                                            SizedBox(height: 16),
                                            SizedBox(
                                              width: double.infinity,
                                              height: 210,
                                              child:ListView.builder(
                                                scrollDirection:
                                                Axis.horizontal,
                                                itemCount: controller
                                                    .recommendationUserModelList
                                                    .length,
                                                itemBuilder: (context, index) {
                                                  MatchedUserModel
                                                  recommendMatchedUserModel =
                                                  controller
                                                      .recommendationUserModelList
                                                      .elementAt(index);
                                                  return GestureDetector(
                                                    onTap: (){
                                                      Get.toNamed(RoutesConstants.otherUserProfile,
                                                          arguments: {"profileUserId" : controller.recommendationUserModelList[index].userId});
                                                    },
                                                    child: Container(
                                                      width:
                                                      MediaQuery.of(context,).size.width * 0.45,
                                                      height: 210,
                                                      margin:const EdgeInsets.only(left: 12,),
                                                      padding:const EdgeInsets.symmetric( horizontal: 8,),
                                                      decoration: ShapeDecoration(
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(
                                                              12,
                                                            ),
                                                          ),
                                                        ),
                                                        image: DecorationImage(
                                                          image: CachedNetworkImageProvider(recommendMatchedUserModel.profilePicture ?? AppConstants.demoUrl,),
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      child: Column(
                                                        children: [
                                                          Container(
                                                            width: double.infinity,
                                                            height: 26,
                                                            padding: const EdgeInsets.symmetric( horizontal: 8,),
                                                            decoration: ShapeDecoration(
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadiusGeometry.only(
                                                                  bottomRight:
                                                                  Radius.circular(
                                                                    12,
                                                                  ),
                                                                  bottomLeft:
                                                                  Radius.circular(
                                                                    12,
                                                                  ),
                                                                ),
                                                              ),
                                                              color: Colors
                                                                  .black
                                                                  .withValues(
                                                                alpha: 0.2,
                                                              ),
                                                            ),
                                                            child: Row(
                                                              crossAxisAlignment:CrossAxisAlignment .center,
                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                              children: [
                                                                Expanded(
                                                                  child: FittedBox(
                                                                    fit: BoxFit
                                                                        .scaleDown,
                                                                    child: CustomBaseTextWidget(
                                                                      title:
                                                                      "${recommendMatchedUserModel.name!}, ${recommendMatchedUserModel.age ?? ""}",
                                                                      titleColor:
                                                                      Colors
                                                                          .white,
                                                                      fontSize:
                                                                      14,
                                                                      fontFamily:
                                                                      FontConstant
                                                                          .archivoMedium,
                                                                      titleTextAlign:
                                                                      TextAlign
                                                                          .center,
                                                                    ),
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  width: 6,
                                                                ),
                                                                SvgPicture.asset(
                                                                  ImageConstants
                                                                      .verifyPurpleIcon,
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Expanded(child: Container()),
                                                          GlassContainer(
                                                            margin: const EdgeInsets.all(8),
                                                            width: double.infinity,
                                                            height: 48,
                                                            gradient: LinearGradient(
                                                              colors: [
                                                                Colors.white
                                                                    .withValues(
                                                                  alpha:
                                                                  0.01,
                                                                ),
                                                                Color(
                                                                  0XFFEE70FD,
                                                                ).withValues(
                                                                  alpha: 0.1,
                                                                ),
                                                              ],
                                                            ),
                                                            blur: 10,
                                                            borderColor: Colors
                                                                .white
                                                                .withValues(
                                                              alpha: 0.1,
                                                            ),
                                                            borderRadius:
                                                            BorderRadius.all(
                                                              Radius.circular(
                                                                8,
                                                              ),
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
                                                                    vertical:
                                                                    8.0,
                                                                    horizontal:
                                                                    12,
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
                                                                        width:
                                                                        52,
                                                                        height:
                                                                        24,
                                                                        child: Stack(
                                                                          children: [
                                                                            Row(
                                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                                              children: [
                                                                                Container(
                                                                                  width: 24,
                                                                                  height: 24,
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
                                                                                    image:recommendMatchedUserModel.photosUrl!.isNotEmpty? DecorationImage(
                                                                                      image: NetworkImage(
                                                                                        recommendMatchedUserModel.photosUrl!.first,
                                                                                      ),
                                                                                      fit: BoxFit.cover,
                                                                                      alignment: Alignment.topCenter,
                                                                                    ):null,
                                                                                  ),
                                                                                ),
                                                                                SizedBox(
                                                                                  width: 4,
                                                                                ),
                                                                                Container(
                                                                                  width: 24,
                                                                                  height: 24,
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
                                                                                        controller.storedUserDataModel!.photosUrl!.first,
                                                                                      ),
                                                                                      fit: BoxFit.cover,
                                                                                      alignment: Alignment.topCenter,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                            Align(
                                                                              alignment: Alignment.center,
                                                                              child: Container(
                                                                                width: 12,
                                                                                height: 12,
                                                                                decoration: BoxDecoration(
                                                                                  color: Color(
                                                                                    0XFF262626,
                                                                                  ),
                                                                                  shape: BoxShape.circle,
                                                                                  border: Border.all(
                                                                                    color: Colors.white,
                                                                                  ),
                                                                                ),
                                                                                child: Center(
                                                                                  child: Padding(
                                                                                    padding: const EdgeInsets.all(
                                                                                      3.0,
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
                                                                        MainAxisAlignment.center,
                                                                        children: [
                                                                          CustomBaseTextWidget(
                                                                            title:
                                                                            "96%",
                                                                            titleColor:
                                                                            Colors.white,
                                                                            fontSize:
                                                                            16,
                                                                            fontFamily:
                                                                            FontConstant.archivoExtraBold,
                                                                            height:
                                                                            1,
                                                                          ),
                                                                          CustomBaseTextWidget(
                                                                            title:
                                                                            AppConstants.matchText.tr,
                                                                            titleColor:
                                                                            Colors.white,
                                                                            fontSize:
                                                                            10,
                                                                            fontFamily:
                                                                            FontConstant.archivoLight,
                                                                            height:
                                                                            1.1,
                                                                          ),
                                                                        ],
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
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        ),
                      ),
              ),
              SizedBox(height: 96),
            ],
          ),
        );
      },
    );
  }
}
