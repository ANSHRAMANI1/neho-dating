import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/models/responses/get_you_like_model.dart';
import 'package:shimmer/shimmer.dart';

class LikeSentProfileWidget extends StatelessWidget {
  final LikeUserModel likeUserModel;

  const LikeSentProfileWidget({super.key, required this.likeUserModel});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return InkWell(
      onTap: (){
        Get.toNamed(RoutesConstants.otherUserProfile,arguments: {"isLikeSent":true,"profileUserId" : likeUserModel.userId});
      },
      child: CachedNetworkImage(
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
                            child: SvgPicture.asset(ImageConstants.energyIcon),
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
                    borderRadius: BorderRadiusGeometry.all(Radius.circular(12)),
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
                    likeUserModel.age != null && likeUserModel.age! > 0 ? CustomBaseTextWidget(
                      title: likeUserModel.age.toString(),
                      titleColor: Colors.white,
                      fontSize: 12,
                      fontFamily: FontConstant.archivoRegular,
                    ) : Container(),
                  ],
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
  }
}
