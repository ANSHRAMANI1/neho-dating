import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/UI/common_widgets/common_inkwell_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_text_form_field.dart';
import 'package:neho_app/UI/screens/chat_flow_screens/chat_profile_screen_dir/chat_profile_widgets.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/main_home_swipe_controller.dart';
import 'package:neho_app/UI/screens/main_home_swipe_section/widgets/place_holder_photo_widget.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/profile_inner_common_widgets.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/validator_constant.dart';
import 'package:neho_app/infrastructure/models/responses/matched_user_response_model.dart';
import 'package:get/get.dart';

class CosmicUserDetailWidget extends StatelessWidget {
  final MatchedUserModel matchedUserModel;

  const CosmicUserDetailWidget({super.key, required this.matchedUserModel});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    // final customColors = Get.theme.extension<MyCustomColors>()!;
    return GetBuilder<MainHomeSwipeController>(
      // init: MainHomeSwipeController(authenticationAPIRepository: Get.find()),
      builder: (MainHomeSwipeController mainHomeSwipeController) {
        return Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              Visibility(
                visible:
                    matchedUserModel.bio != null &&
                    matchedUserModel.bio!.isNotEmpty,
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomBaseTextWidget(
                        title: AppConstants.bio.tr,
                        fontSize: 20,
                        fontFamily: FontConstant.archivoMedium,
                        titleColor: customColors.onBoardTitleColor,
                      ),
                      SizedBox(height: 8),
                      CustomBaseTextWidget(
                        title: matchedUserModel.bio,
                        fontSize: 14,
                        fontFamily: FontConstant.archivoRegular,
                        titleColor: customColors.onBoardDescColor,
                      ),
                      SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
              NehoCustomGlassContainer(
                width: double.infinity,
                glassPadding: const EdgeInsets.all(16),
                borderRadius: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomBaseTextWidget(
                      title: AppConstants.aboutMeText.tr,
                      fontSize: 20,
                      fontFamily: FontConstant.archivoMedium,
                      titleColor: customColors.onBoardTitleColor,
                    ),
                    SizedBox(height: 16),
                    Wrap(
                      runSpacing: 8,
                      spacing: 8,
                      children: [
                        matchedUserModel.education != null &&
                                matchedUserModel.education!.collegeName != null
                            ? NehoCustomGlassContainer(
                                matching:
                                    matchedUserModel.commonFields != null &&
                                    matchedUserModel
                                            .commonFields!
                                            .sameCollege !=
                                        null &&
                                    matchedUserModel.commonFields!.sameCollege!,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      ImageConstants.educationIcon,
                                      colorFilter: ColorFilter.mode(
                                        customColors.onBoardTitleColor!,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    CustomBaseTextWidget(
                                      title: matchedUserModel
                                          .education!
                                          .collegeName,
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoMedium,
                                    ),
                                  ],
                                ),
                              )
                            : Container(),
                        matchedUserModel.lifestyle != null &&
                                matchedUserModel.lifestyle!.smoking != null
                            ? NehoCustomGlassContainer(
                                matching:
                                    matchedUserModel.commonFields != null &&
                                    matchedUserModel
                                            .commonFields!
                                            .lifestyleMatches !=
                                        null &&
                                    matchedUserModel
                                            .commonFields!
                                            .lifestyleMatches!
                                            .smokingMatch !=
                                        null &&
                                    matchedUserModel
                                        .commonFields!
                                        .lifestyleMatches!
                                        .smokingMatch!,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      ImageConstants.smokeIcon,
                                      colorFilter: ColorFilter.mode(
                                        customColors.onBoardTitleColor!,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    CustomBaseTextWidget(
                                      title: matchedUserModel
                                          .lifestyle!
                                          .smoking!
                                          .tr,
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoMedium,
                                    ),
                                  ],
                                ),
                              )
                            : Container(),
                        NehoCustomGlassContainer(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                matchedUserModel.gender == "male"
                                    ? ImageConstants.maleIcon
                                    : matchedUserModel.gender == "female"
                                    ? ImageConstants.femaleIcon
                                    : ImageConstants.nonBinaryIcon,
                                colorFilter: ColorFilter.mode(
                                  customColors.onBoardTitleColor!,
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 4),
                              CustomBaseTextWidget(
                                title: matchedUserModel.gender!.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontSize: 14,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                            ],
                          ),
                        ),
                        NehoCustomGlassContainer(
                          matching:
                              matchedUserModel.commonFields != null &&
                              matchedUserModel.commonFields!.lifestyleMatches !=
                                  null &&
                              matchedUserModel
                                      .commonFields!
                                      .lifestyleMatches!
                                      .workoutMatch !=
                                  null &&
                              matchedUserModel
                                  .commonFields!
                                  .lifestyleMatches!
                                  .workoutMatch!,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                ImageConstants.workoutIcon,
                                colorFilter: ColorFilter.mode(
                                  customColors.onBoardTitleColor!,
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 4),
                              CustomBaseTextWidget(
                                title: matchedUserModel.lifestyle!.workout!.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontSize: 14,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                            ],
                          ),
                        ),
                        NehoCustomGlassContainer(
                          matching:
                              matchedUserModel.commonFields != null &&
                              matchedUserModel.commonFields!.lifestyleMatches !=
                                  null &&
                              matchedUserModel
                                      .commonFields!
                                      .lifestyleMatches!
                                      .drinkingMatch !=
                                  null &&
                              matchedUserModel
                                  .commonFields!
                                  .lifestyleMatches!
                                  .drinkingMatch!,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                ImageConstants.drinkIcon,
                                colorFilter: ColorFilter.mode(
                                  customColors.onBoardTitleColor!,
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 4),
                              CustomBaseTextWidget(
                                title: matchedUserModel.lifestyle!.drinking!.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontSize: 14,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                            ],
                          ),
                        ),
                        NehoCustomGlassContainer(
                          matching:
                              matchedUserModel.commonFields != null &&
                              matchedUserModel.commonFields!.familyMatches !=
                                  null &&
                              matchedUserModel
                                      .commonFields!
                                      .familyMatches!
                                      .wantKidsMatch !=
                                  null &&
                              matchedUserModel
                                  .commonFields!
                                  .familyMatches!
                                  .wantKidsMatch!,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                ImageConstants.haveKidsIcon,
                                colorFilter: ColorFilter.mode(
                                  customColors.onBoardTitleColor!,
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 4),
                              CustomBaseTextWidget(
                                title: matchedUserModel.family!.haveKids!.tr,
                                titleColor: customColors.onBoardTitleColor,
                                fontSize: 14,
                                fontFamily: FontConstant.archivoMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              (matchedUserModel.photosUrl != null &&
                      matchedUserModel.photosUrl!.isNotEmpty &&
                      matchedUserModel.photosUrl!.length > 1 &&
                      matchedUserModel.photosUrl!.elementAt(1).isNotEmpty)
                  ? Column(
                      children: [
                        CachedNetworkImage(
                          key: ValueKey(
                            matchedUserModel.photosUrl!.elementAt(1),
                          ),
                          cacheManager:
                              CachedNetworkImageProvider.defaultCacheManager,
                          useOldImageOnUrlChange: true,
                          width: double.infinity,
                          height: MediaQuery.of(context).size.width * 1.1,
                          imageUrl: matchedUserModel.photosUrl!.elementAt(1),
                          imageBuilder: (context, imageProvider) => Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.width * 1.1,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          placeholder: (context, url) =>
                              PlaceHolderPhotoWidget(),
                          errorWidget: (context, url, error) =>
                              PlaceHolderPhotoWidget(),
                        ),
                        SizedBox(height: 16),
                      ],
                    )
                  : Container(),
              NehoCustomGlassContainer(
                width: double.infinity,
                glassPadding: const EdgeInsets.all(16),
                borderRadius: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomBaseTextWidget(
                      title: AppConstants.iAmLookingForText.tr,
                      fontSize: 20,
                      fontFamily: FontConstant.archivoMedium,
                      titleColor: customColors.onBoardTitleColor,
                    ),
                    SizedBox(height: 16),
                    Wrap(
                      runSpacing: 8,
                      spacing: 8,
                      children: [
                        ...matchedUserModel.relationshipGoal!.map(
                          (interest) => NehoCustomGlassContainer(
                            containerText: interest.tr,
                            matching:
                                matchedUserModel.commonFields != null &&
                                matchedUserModel
                                        .commonFields!
                                        .commonRelationshipGoals !=
                                    null &&
                                matchedUserModel
                                    .commonFields!
                                    .commonRelationshipGoals!
                                    .contains(interest),
                          ),
                        ),
                        ...matchedUserModel.valuesInPerson!.map(
                          (interest) => NehoCustomGlassContainer(
                            containerText: interest.tr,
                            matching:
                                matchedUserModel.commonFields != null &&
                                matchedUserModel.commonFields!.commonValues !=
                                    null &&
                                matchedUserModel.commonFields!.commonValues!
                                    .contains(interest),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              NehoCustomGlassContainer(
                width: double.infinity,
                glassPadding: const EdgeInsets.all(16),
                borderRadius: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomBaseTextWidget(
                      title: AppConstants.iLoveDoingText.tr,
                      fontSize: 20,
                      fontFamily: FontConstant.archivoMedium,
                      titleColor: customColors.onBoardTitleColor,
                    ),
                    SizedBox(height: 16),
                    Wrap(
                      runSpacing: 8,
                      spacing: 8,
                      children: [
                        ...matchedUserModel.interests!.map(
                          (interest) => NehoCustomGlassContainer(
                            containerText: interest.tr,
                            matching:
                                matchedUserModel.commonFields != null &&
                                matchedUserModel
                                        .commonFields!
                                        .commonInterests !=
                                    null &&
                                matchedUserModel.commonFields!.commonInterests!
                                    .contains(interest),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              (matchedUserModel.photosUrl != null &&
                      matchedUserModel.photosUrl!.isNotEmpty &&
                      matchedUserModel.photosUrl!.length > 2 &&
                      matchedUserModel.photosUrl!.elementAt(2).isNotEmpty)
                  ? Column(
                      children: [
                        CachedNetworkImage(
                          key: ValueKey(
                            matchedUserModel.photosUrl!.elementAt(2),
                          ),
                          cacheManager:
                              CachedNetworkImageProvider.defaultCacheManager,
                          useOldImageOnUrlChange: true,
                          width: double.infinity,
                          height: MediaQuery.of(context).size.width * 1.1,
                          imageUrl: matchedUserModel.photosUrl!.elementAt(2),
                          imageBuilder: (context, imageProvider) => Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.width * 1.1,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          placeholder: (context, url) =>
                              PlaceHolderPhotoWidget(),
                          errorWidget: (context, url, error) =>
                              PlaceHolderPhotoWidget(),
                        ),
                        SizedBox(height: 16),
                      ],
                    )
                  : Container(),
              NehoCustomGlassContainer(
                width: double.infinity,
                glassPadding: const EdgeInsets.all(16),
                borderRadius: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomBaseTextWidget(
                      title: AppConstants.essentialsText.tr,
                      fontSize: 20,
                      fontFamily: FontConstant.archivoMedium,
                      titleColor: customColors.onBoardTitleColor,
                    ),
                    SizedBox(height: 16),
                    Wrap(
                      runSpacing: 8,
                      spacing: 8,
                      children: [
                        matchedUserModel.commonFields != null &&
                                matchedUserModel.commonFields!.distance !=
                                    null &&
                                matchedUserModel
                                    .commonFields!
                                    .distance!
                                    .isNotEmpty
                            ? NehoCustomGlassContainer(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      ImageConstants.locationIcon,
                                      colorFilter: ColorFilter.mode(
                                        customColors.onBoardTitleColor!,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    CustomBaseTextWidget(
                                      title: matchedUserModel
                                          .commonFields!
                                          .distance,
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoMedium,
                                    ),
                                  ],
                                ),
                              )
                            : Container(),
                        matchedUserModel.height != null
                            ? NehoCustomGlassContainer(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      ImageConstants.heightIcon,
                                      colorFilter: ColorFilter.mode(
                                        customColors.onBoardTitleColor!,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    CustomBaseTextWidget(
                                      title: "${matchedUserModel.height!}CM",
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoMedium,
                                    ),
                                  ],
                                ),
                              )
                            : Container(),
                        matchedUserModel.work != null &&
                                matchedUserModel.work!.workRole != null
                            ? NehoCustomGlassContainer(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      ImageConstants.workBagIcon,
                                      colorFilter: ColorFilter.mode(
                                        customColors.onBoardTitleColor!,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    CustomBaseTextWidget(
                                      title: matchedUserModel.work!.workRole,
                                      titleColor:
                                          customColors.onBoardTitleColor,
                                      fontSize: 14,
                                      fontFamily: FontConstant.archivoMedium,
                                    ),
                                  ],
                                ),
                              )
                            : Container(),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              (matchedUserModel.photosUrl != null &&
                      matchedUserModel.photosUrl!.isNotEmpty &&
                      matchedUserModel.photosUrl!.length > 3 &&
                      matchedUserModel.photosUrl!.elementAt(3).isNotEmpty)
                  ? Column(
                      children: [
                        CachedNetworkImage(
                          key: ValueKey(
                            matchedUserModel.photosUrl!.elementAt(3),
                          ),
                          cacheManager:
                              CachedNetworkImageProvider.defaultCacheManager,
                          useOldImageOnUrlChange: true,
                          width: double.infinity,
                          height: MediaQuery.of(context).size.width * 1.1,
                          imageUrl: matchedUserModel.photosUrl!.elementAt(3),
                          imageBuilder: (context, imageProvider) => Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.width * 1.1,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          placeholder: (context, url) =>
                              PlaceHolderPhotoWidget(),
                          errorWidget: (context, url, error) =>
                              PlaceHolderPhotoWidget(),
                        ),
                        SizedBox(height: 16),
                      ],
                    )
                  : Container(),
              (matchedUserModel.language != null &&
                      matchedUserModel.language!.isNotEmpty)
                  ? Column(
                      children: [
                        NehoCustomGlassContainer(
                          width: double.infinity,
                          glassPadding: const EdgeInsets.all(16),
                          borderRadius: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomBaseTextWidget(
                                title: AppConstants.language.tr,
                                fontSize: 20,
                                fontFamily: FontConstant.archivoMedium,
                                titleColor: customColors.onBoardTitleColor,
                              ),
                              SizedBox(height: 16),
                              Wrap(
                                runSpacing: 8,
                                spacing: 8,
                                children: [
                                  ...matchedUserModel.language!.map(
                                    (interest) => NehoCustomGlassContainer(
                                      containerText: interest,
                                      matching:
                                          matchedUserModel.commonFields !=
                                              null &&
                                          matchedUserModel
                                                  .commonFields!
                                                  .commonLanguages !=
                                              null &&
                                          matchedUserModel
                                              .commonFields!
                                              .commonLanguages!
                                              .contains(interest),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                      ],
                    )
                  : Container(),
              (matchedUserModel.photosUrl != null &&
                      matchedUserModel.photosUrl!.isNotEmpty &&
                      matchedUserModel.photosUrl!.length > 4 &&
                      matchedUserModel.photosUrl!.elementAt(4).isNotEmpty)
                  ? Column(
                      children: [
                        CachedNetworkImage(
                          key: ValueKey(
                            matchedUserModel.photosUrl!.elementAt(4),
                          ),
                          cacheManager:
                              CachedNetworkImageProvider.defaultCacheManager,
                          useOldImageOnUrlChange: true,
                          width: double.infinity,
                          height: MediaQuery.of(context).size.width * 1.1,
                          imageUrl: matchedUserModel.photosUrl!.elementAt(4),
                          imageBuilder: (context, imageProvider) => Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.width * 1.1,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          placeholder: (context, url) =>
                              PlaceHolderPhotoWidget(),
                          errorWidget: (context, url, error) =>
                              PlaceHolderPhotoWidget(),
                        ),
                        SizedBox(height: 16),
                      ],
                    )
                  : Container(),
              (matchedUserModel.photosUrl != null &&
                      matchedUserModel.photosUrl!.isNotEmpty &&
                      matchedUserModel.photosUrl!.length > 5 &&
                      matchedUserModel.photosUrl!.elementAt(5).isNotEmpty)
                  ? Column(
                      children: [
                        CachedNetworkImage(
                          key: ValueKey(
                            matchedUserModel.photosUrl!.elementAt(5),
                          ),
                          cacheManager:
                              CachedNetworkImageProvider.defaultCacheManager,
                          useOldImageOnUrlChange: true,
                          width: double.infinity,
                          height: MediaQuery.of(context).size.width * 1.1,
                          imageUrl: matchedUserModel.photosUrl!.elementAt(5),
                          imageBuilder: (context, imageProvider) => Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.width * 1.1,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.all(
                                  Radius.circular(16),
                                ),
                              ),
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          placeholder: (context, url) =>
                              PlaceHolderPhotoWidget(),
                          errorWidget: (context, url, error) =>
                              PlaceHolderPhotoWidget(),
                        ),
                        SizedBox(height: 16),
                      ],
                    )
                  : Container(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12.0),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomInkWell(
                    onTap: () {
                      Future.delayed(const Duration(milliseconds: 150), () {
                        final parentContext = Get.context;
                        if (parentContext != null && parentContext.mounted) {
                          ChatProfileBottomSheet.showNehoChatHomeGlassBottomSheet(
                            context: parentContext,
                            height: 640,
                            title: "",
                            child: Builder(
                              builder: (sheetContext) {
                                return Column(
                                  children: [
                                    SizedBox(
                                      height: 464,
                                      child: SingleChildScrollView(
                                        physics: const BouncingScrollPhysics(),
                                        child: Column(
                                          children: [
                                            const SizedBox(height: 24),
                                            Container(
                                              height: 80,
                                              width: 80,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                image: DecorationImage(
                                                  image: NetworkImage(
                                                    matchedUserModel
                                                        .profilePicture!,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 16),
                                            CustomBaseTextWidget(
                                              title:
                                                  "${AppConstants.reportText.tr} ${matchedUserModel.username!}",
                                              titleColor: customColors
                                                  .onBoardTitleColor,
                                              fontFamily:
                                                  FontConstant.archivoSemiBold,
                                              fontSize: 24,
                                            ),
                                            const SizedBox(height: 4),
                                            CustomBaseTextWidget(
                                              title: AppConstants
                                                  .reportSubtitle
                                                  .tr,
                                              titleColor:
                                                  customColors.onBoardDescColor,
                                              fontFamily:
                                                  FontConstant.archivoRegular,
                                              titleTextAlign: TextAlign.center,
                                              fontSize: 16,
                                            ),
                                            const SizedBox(height: 16),
                                            Obx(() {
                                              return NehoSelectableList(
                                                options: mainHomeSwipeController
                                                    .reportsList,
                                                selectedList:
                                                    mainHomeSwipeController
                                                        .reportSelected
                                                        .toList(),
                                                onSelect: (value) {
                                                  mainHomeSwipeController
                                                      .updateReport(
                                                        value,
                                                        sheetContext,
                                                        matchedUserModel
                                                            .userId!,
                                                      );
                                                },
                                              );
                                            }),
                                            NehoCustomTextFormField(
                                              textEditingController:
                                                  mainHomeSwipeController
                                                      .reportDes,
                                              hintText: AppConstants
                                                  .reportsTextHint
                                                  .tr,
                                              maxLine: 4,
                                              focusNode: mainHomeSwipeController
                                                  .reportNode,
                                              hasFocus: mainHomeSwipeController
                                                  .reportNode
                                                  .hasFocus,
                                              customValidator: (value) {
                                                return ValidatorConstant.validateName(
                                                  value: value,
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    NehoCustomButton(
                                      color: customColors.redColor,
                                      buttonText: AppConstants.reportText.tr,
                                      titleColor: Colors.white,
                                      isPrimary: true,
                                      onCustomButtonTap: () async {
                                        if (mainHomeSwipeController
                                            .messages
                                            .value
                                            .isEmpty) {
                                          MethodConstants.showCustomToastNotification(
                                            title: AppConstants.invalidText.tr,
                                            message: "Please select a reason",
                                            status: 1,
                                            toastColor:
                                                customColors.errorColor!,
                                            context: sheetContext,
                                          );
                                          return;
                                        }
                                        final apiContext = sheetContext;
                                        if (apiContext.mounted) {
                                          log(
                                            "✅ API Context is mounted - calling report API",
                                          );
                                          await mainHomeSwipeController
                                              .reportUserAPI(
                                                context: apiContext,
                                                userId:
                                                    matchedUserModel.userId!,
                                                cotextPerfect: false,
                                                message:
                                                    "${mainHomeSwipeController.messages.value} ${mainHomeSwipeController.reportDes.text.isNotEmpty ? mainHomeSwipeController.reportDes.text : ''}",
                                                customColors: customColors,
                                              );
                                          if (sheetContext.mounted) {
                                            if (mainHomeSwipeController
                                                    .reportSuccess
                                                    .value ==
                                                true) {
                                              MethodConstants.showCustomToastNotification(
                                                title:
                                                    AppConstants.successText.tr,
                                                message: mainHomeSwipeController
                                                    .reportResponse
                                                    .value,
                                                status: 0,
                                                toastColor:
                                                    customColors.successColor!,
                                                context: sheetContext,
                                              );
                                              Navigator.of(sheetContext).pop();
                                              return;
                                            } else {
                                              MethodConstants.showCustomToastNotification(
                                                title:
                                                    AppConstants.invalidText.tr,
                                                message: mainHomeSwipeController
                                                    .reportResponse
                                                    .value,
                                                status: 1,
                                                toastColor:
                                                    customColors.errorColor!,
                                                context: sheetContext,
                                              );
                                              Navigator.of(sheetContext).pop();
                                              return;
                                            }
                                          }
                                        } else {
                                          log("❌ API Context not mounted!");
                                        }
                                      },
                                    ),
                                  ],
                                );
                              },
                            ),
                          );
                        } else {
                          log("❌ Parent context not available or not mounted");
                        }
                      });
                    },
                    child: CustomBaseTextWidget(
                      title: AppConstants.reportText.tr,
                      titleColor: customColors.errorColor,
                      underline: true,
                      underlineColor: customColors.errorColor,
                      titleTextAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 60),
            ],
          ),
        );
      },
    );
  }
}
