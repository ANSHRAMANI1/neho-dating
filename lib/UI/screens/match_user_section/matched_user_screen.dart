import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/match_user_section/matched_profile_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/screens/match_user_section/match_user_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/models/responses/swipe_user_response_model.dart';

import '../../../infrastructure/commons/constants/app_routes.dart';

class MatchedUserScreen extends GetView<MatchUserController> {
  const MatchedUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MatchUserController>(
      init: MatchUserController(authenticationAPIRepository: Get.find()),
      builder: (MatchUserController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          body: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.all(16),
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
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImageConstants.matchTextImage,
                        width: MediaQuery.of(context).size.width * 0.6,
                        fit: BoxFit.fitWidth,
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      SizedBox(
                        width: 286,
                        height: 212,
                        child: Stack(
                          children: [
                            MatchedProfileWidget(
                              user: controller.matchedUserData.value,
                              current: false,
                            ),
                            MatchedProfileWidget(
                              user: MatchedUser(
                                userId: controller.userDataModel.value.id,
                                profilePicture: controller.userDataModel.value.profilePicture,
                                name: controller.userDataModel.value.name,
                                username: controller.userDataModel.value.username,
                                gender: controller.userDataModel.value.gender,

                              ),
                              current: true,
                            ),
                            Center(
                              child: Container(
                                width: 64,
                                height: 64,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: customColors.purpuleColor,
                                  border: Border.all(
                                    width: 2,
                                    color: Colors.white,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withValues(alpha: 0.25),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                child: SvgPicture.asset(
                                  ImageConstants.heartCompareIcon,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      Column(
                        children: [
                          CustomBaseTextWidget(
                            title: AppConstants.itsMatchTitleText.tr,
                            titleColor: customColors.onBoardTitleColor,
                            fontSize: 24,
                            fontFamily: FontConstant.archivoSemiBold,
                          ),
                          SizedBox(
                            height: 2,
                          ),
                          CustomBaseTextWidget(
                            title: AppConstants.itsMatchDescText.tr,
                            titleColor: customColors.onBoardDescColor,
                            fontSize: 16,
                            fontFamily: FontConstant.archivoRegular,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                Column(
                  children: [
                    NehoCustomButton(
                      buttonText: AppConstants.startChatText.tr,
                      isPrimary: true,onCustomButtonTap: () {
                      Get.toNamed(
                        RoutesConstants.chatDetailsScreen,
                        arguments: { "userId" : controller.matchedUserData.value.userId,
                      "userUserName" : controller.matchedUserData.value.username,
                      "userPhotoUrl" : controller.matchedUserData.value.profilePicture,
                      "userOpeningQes" : controller.matchedUserData.value.preferredOpening,

                        },
                      );
                      },
                    ),
                    SizedBox(height: 12),
                    NehoCustomButton(
                      buttonText: AppConstants.notNowText.tr,
                      secondary: true,
                      onCustomButtonTap: () {
                        Get.back();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
