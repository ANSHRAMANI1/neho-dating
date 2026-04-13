import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/profile_screen.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/common_glass_container.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_screen_dir/custom_widgets/joined_curve_segment_progress_bar.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

class ProfileScreenHeaderWidget extends StatelessWidget {
  final UserDataModel userDataModel;

  const ProfileScreenHeaderWidget({super.key, required this.userDataModel});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return CommonGlassContainer(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      height: 170,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 48,
                width: 48,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: userDataModel.isVerified!
                      ? Border.all(color: Color(0xFF69A0FF), width: 1.5)
                      : null,

                  image: DecorationImage(
                    image: NetworkImage(userDataModel.photosUrl!.first),
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomBaseTextWidget(
                          title: userDataModel.name,
                          titleColor: customColors.onBoardTitleColor,
                          fontSize: 20,
                          fontFamily: FontConstant.archivoMedium,
                        ),
                        SizedBox(width: 4),
                        Visibility(
                          visible:
                              userDataModel.isVerified != null &&
                              userDataModel.isVerified!,
                          child: SvgPicture.asset(
                            ImageConstants.verifyBlueIcon,
                          ),
                        ),
                      ],
                    ),
                    CustomBaseTextWidget(
                      title: "@${userDataModel.username}",
                      titleColor: customColors.onBoardDescColor,
                      fontSize: 12,
                      fontFamily: FontConstant.archivoRegular,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12),
              InkWell(
                onTap: () {
                  Get.toNamed(RoutesConstants.editProfileScreen);
                },
                child: SvgPicture.asset(
                  ImageConstants.editIcon,
                  colorFilter: ColorFilter.mode(
                    customColors.onBoardTitleColor!,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 32),
          Column(
            children: [
              JoinedCurveSegmentProgressBar(
                progress: userDataModel.howMuchProfileCompleted!.toInt() / 100,
                segments: ((MediaQuery.of(context).size.width - 72) / 5)
                    .toInt(),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomBaseTextWidget(
                    title: AppConstants.engagingProfile.tr,
                    titleColor: customColors.onBoardTitleColor,
                    fontSize: 12,
                    fontFamily: FontConstant.archivoRegular,
                  ),
                  CustomBaseTextWidget(
                    title: "${userDataModel.howMuchProfileCompleted}%",
                    titleColor: customColors.purpuleColor,
                    fontSize: 20,
                    fontFamily: FontConstant.archivoSemiBold,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class GetVerifyBadgeWidget extends StatelessWidget {
  final UserDataModel userDataModel;
  final VoidCallback onTab;

  const GetVerifyBadgeWidget({super.key, required this.userDataModel,required this.onTab,});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Visibility(
      visible: !(userDataModel.isVerified != null && userDataModel.isVerified!),
      child: CustomInkWell(onTap: onTab,
        child: Container(
          width: double.infinity,
          height: 56,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            color: customColors.blueColor,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                ImageConstants.verifyIcon,
                // colorFilter: ColorFilter.mode(customColors.onBoardTitleColor!, BlendMode.srcIn),
              ),
              SizedBox(width: 10),
              CustomBaseTextWidget(
                title: AppConstants.profileVerify.tr,
                titleColor: customColors.brandColor,
                fontSize: 16,
                fontFamily: FontConstant.archivoMedium,
              ),
              Spacer(),
              SvgPicture.asset(
                ImageConstants.nextIcon,
                colorFilter: ColorFilter.mode(
                  customColors.brandColor!,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CosmicBoostComplimentCountRowWidget extends StatelessWidget {
  final UserDataModel userDataModel;

  const CosmicBoostComplimentCountRowWidget({
    super.key,
    required this.userDataModel,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            Get.toNamed(RoutesConstants.cosmicBoostScreen);
          },
          child: CommonGlassContainer(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            height: 136,
            width: MediaQuery.of(context).size.width * 0.44,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NehoCustomGlassEffectButton2(
                  onTap: () {},
                  imagePath: ImageConstants.boostIcon,
                  iconColor: customColors.purpuleColor,
                ),
                SizedBox(height: 16),
                CustomBaseTextWidget(
                  title: AppConstants.cosmicBoost.tr,
                  titleColor: customColors.onBoardTitleColor,
                  fontSize: 16,
                  fontFamily: FontConstant.archivoMedium,
                ),
                CustomBaseTextWidget(
                  title:
                      "${userDataModel.boostCount} ${AppConstants.cosmicBoostLeft.tr}",
                  titleColor: customColors.onBoardDescColor,
                  fontSize: 12,
                  fontFamily: FontConstant.archivoRegular,
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Get.toNamed(RoutesConstants.complimentBoostScreen);
          },
          child: CommonGlassContainer(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            height: 136,
            width: MediaQuery.of(context).size.width * 0.44,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NehoCustomGlassEffectButton2(
                  onTap: () {},
                  imagePath: ImageConstants.compliment,
                  iconColor: customColors.purpuleColor,
                ),
                SizedBox(height: 16),
                CustomBaseTextWidget(
                  title: AppConstants.compliment.tr,

                  titleColor: customColors.onBoardTitleColor,
                  fontSize: 16,
                  fontFamily: FontConstant.archivoMedium,
                ),
                CustomBaseTextWidget(
                  title:
                      "${userDataModel.complimentCount} ${AppConstants.complimentLeft.tr}",
                  titleColor: customColors.onBoardDescColor,
                  fontSize: 12,
                  fontFamily: FontConstant.archivoRegular,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class PlanDetailWidget extends StatelessWidget {
  final UserDataModel userDataModel;

  const PlanDetailWidget({super.key, required this.userDataModel});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return CommonGlassContainer(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      height: 132,
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              NehoCustomGlassEffectButton2(
                onTap: () {},
                imagePath: ImageConstants.freePlan,
                iconColor: customColors.purpuleColor,
                height: 48,
                width: 48,
              ),
              SizedBox(width: 16),
              Column(
                children: [
                  CustomBaseTextWidget(
                    title: AppConstants.freePlan.tr,
                    titleColor: customColors.onBoardTitleColor,
                    fontSize: 16,
                    fontFamily: FontConstant.archivoMedium,
                  ),
                  SizedBox(height: 4),
                  CustomBaseTextWidget(
                    title: AppConstants.currentPlan.tr,
                    titleColor: customColors.onBoardDescColor,
                    fontSize: 12,
                    fontFamily: FontConstant.archivoRegular,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              Get.toNamed(RoutesConstants.subscriptionScreen);
            },
            child: Row(
              children: [
                Container(
                  padding: EdgeInsetsGeometry.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: customColors.onBoardTitleColor,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  child: Center(
                    child: CustomBaseTextWidget(
                      title: AppConstants.upgradePlan.tr,
                      titleColor: customColors.brandColor,
                      fontSize: 14,
                      fontFamily: FontConstant.archivoMedium,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CompatibilityCompareProfileWidget extends StatelessWidget {
  final UserDataModel userDataModel;

  const CompatibilityCompareProfileWidget({
    super.key,
    required this.userDataModel,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          // BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset(
              ImageConstants.capabilityPartner2,
              fit: BoxFit.fitWidth,
              alignment: Alignment(0, 0.23),
            ),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
              child: Container(color: Colors.black.withValues(alpha: 0.60)),
            ),
          ),
          CustomInkWell(
            onTap: () {
              Get.toNamed(RoutesConstants.checkCompatibilityPartnerScreen);
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: customColors.loginUpperBgColor?.withValues(
                  alpha: 0.2,
                ), // optional soft tint
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomBaseTextWidget(
                    title: AppConstants.checkCompatibilityPartnerText.tr,
                    titleColor: Colors.white,
                    // titleColor: customColors.brandColor,
                    fontSize: 18,
                    fontFamily: FontConstant.archivoMedium,
                  ),
                  SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: customColors.customTextFieldBorderColor,
                    ),
                    child: CustomBaseTextWidget(
                      title: AppConstants.checkNow.tr,
                      titleColor: customColors.onBoardTitleColor,
                      fontSize: 14,
                      fontFamily: FontConstant.archivoMedium,
                    ).paddingSymmetric(horizontal: 16, vertical: 8),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StreakProfileWidget extends StatelessWidget {
  final UserDataModel userDataModel;
  final List<String> week;

  const StreakProfileWidget({
    super.key,
    required this.userDataModel,
    required this.week,
  });

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return CommonGlassContainer(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      height: 260,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(ImageConstants.fireIcon),
          SizedBox(height: 8),
          CustomBaseTextWidget(
            title:
                "${userDataModel.streakCount} ${AppConstants.streakTitle.tr}",
            titleColor: customColors.onBoardTitleColor,
            fontSize: 18,
            fontFamily: FontConstant.archivoMedium,
          ),
          CustomBaseTextWidget(
            title:
                "${userDataModel.strikeDayCount} ${AppConstants.streakSubText.tr}",
            titleColor: customColors.onBoardDescColor,
            fontSize: 10,
            fontFamily: FontConstant.archivoRegular,
          ),
          SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(week.length, (index) {
                return StreakGlassContainer(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  height: 64,
                  width: (MediaQuery.of(context).size.width - 84) / 7,
                  radius: 16,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CustomBaseTextWidget(
                        title: week[index],
                        titleColor: customColors.onBoardTitleColor,
                        fontSize: 10,
                        maxLine: 1,
                        fontFamily: FontConstant.archivoRegular,
                      ),
                      Container(
                        padding: EdgeInsets.all(4),
                        height: 24,
                        width: 24,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: customColors.customTextFieldBorderColor,
                        ),
                        child: SvgPicture.asset(
                          ImageConstants.fireIcon,
                          // colorFilter: ColorFilter.mode(customColors.onBoardTitleColor!, BlendMode.srcIn),
                        ),
                      ),
                    ],
                  ),
                ).paddingOnly(right: 3);
              }),
            ),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: NehoPrimaryButtonSmall(
                  text: AppConstants.redeemPoints.tr,
                  onTap: () {
                    Get.toNamed(RoutesConstants.redeemPointsScreen);
                  },
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: NehoPrimaryButtonSmall(
                  text: AppConstants.referToFriend.tr,
                  onTap: () {},
                  isSecondary: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
