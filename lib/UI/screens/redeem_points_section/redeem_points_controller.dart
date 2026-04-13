import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/profile_setup_section/custom_widgets/bottom_sheet_decoration_widget.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/admit_rewards_points_model.dart';
import 'package:neho_app/infrastructure/models/responses/deduct_user_rewards_points_model.dart';

class RedeemPointsController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  RedeemPointsController({required this.authenticationAPIRepository});

  RxBool noData = false.obs;
  RxBool apiLoader = true.obs;

  AdmitRewardPointsModel? admitRewardPointsModel;
  Rx<AdmitRewardPointsModel> afterAPIAdmitRewardPointsModel =
      AdmitRewardPointsModel().obs;
  RxList<RewardDataModel> rewardDataList = <RewardDataModel>[].obs;

  RxList<String> initialWeekList = <String>[].obs;
  RxList<String> streakDayList = <String>[].obs;
  RxInt pointCount = 0.obs;
  RxInt streakCount = 0.obs;
  RxBool deductAPICallLoader = false.obs;

  @override
  void onInit() {
    initialWeekList.value = [
      AppConstants.sun,
      AppConstants.mon,
      AppConstants.tue,
      AppConstants.wed,
      AppConstants.thu,
      AppConstants.fri,
      AppConstants.sat,
    ];
    loadRewardData(noLoader: true);
    update();
    super.onInit();
  }

  loadRewardData({required bool noLoader}) async {
    if (noLoader) {
      apiLoader.value = true;
      update();
    }

    admitRewardPointsModel = await authenticationAPIRepository
        .admitRewardsPointsRepo(context: Get.context!);

    if (admitRewardPointsModel != null) {
      afterAPIAdmitRewardPointsModel.value = admitRewardPointsModel!;
      pointCount.value = afterAPIAdmitRewardPointsModel.value.rewardPoints!;
      streakCount.value =
          afterAPIAdmitRewardPointsModel.value.dailyStreakCount!;
      if (afterAPIAdmitRewardPointsModel.value.data != null &&
          afterAPIAdmitRewardPointsModel.value.data!.isNotEmpty) {
        rewardDataList.value = afterAPIAdmitRewardPointsModel.value.data!;
        streakDayList.value =
            afterAPIAdmitRewardPointsModel.value.weekDayStatus!;
        noData.value = false;
        apiLoader.value = false;
        update();
      } else {
        noData.value = true;
        apiLoader.value = false;
        update();
      }
    } else {
      noData.value = true;
      apiLoader.value = false;
      update();
    }
  }

  showUnlockCompatibilityConfirmationBottomSheet({
    required BuildContext context,
    required RewardDataModel rewardDataModel,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return BottomSheetDecorationWidget(
          height: 390,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                child: Container(
                  width: 40,
                  height: 6,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.all(
                        Radius.circular(3),
                      ),
                    ),
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                height: 40,
                padding: const EdgeInsets.only(right: 16, left: 16, top: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(child: Container()),
                    Obx(
                      () => NehoCustomGlassEffectButton2(
                        onTap: deductAPICallLoader.value
                            ? () {}
                            : () {
                                Navigator.pop(navigatorContext);
                              },
                        imagePath: ImageConstants.closeIcon,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 16,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.all(
                            Radius.circular(12),
                          ),
                        ),
                        color: Colors.white,
                      ),
                      padding: const EdgeInsets.all(16),
                      child: SvgPicture.asset(
                        ImageConstants.energyIcon,
                        colorFilter: ColorFilter.mode(
                          customColors.purpuleColor!,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Column(
                      children: [
                        CustomBaseTextWidget(
                          title: "${rewardDataModel.title}",
                          fontFamily: FontConstant.archivoSemiBold,
                          titleColor: customColors.onBoardTitleColor,
                          fontSize: 24,
                          titleTextAlign: TextAlign.center,
                          maxLine: 1,
                          textOverflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        CustomBaseTextWidget(
                          title: "${rewardDataModel.body}",
                          fontFamily: FontConstant.archivoRegular,
                          titleColor: customColors.onBoardTitleColor,
                          fontSize: 16,
                          titleTextAlign: TextAlign.center,
                          maxLine: 2,
                          textOverflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Obx(
                () => Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: NehoCustomButton(
                    buttonText:
                        "${AppConstants.spendText.tr} ${rewardDataModel.maxCount} ${AppConstants.pointsText.tr}",
                    isPrimary: true,
                    loading: deductAPICallLoader.value,
                    onCustomButtonTap: () async {
                      deductAPICallLoader.value = true;
                      update();
                      Map<String, dynamic> deductPointRequestBody = {
                        "points": rewardDataModel.maxCount,
                        "reason": rewardDataModel.title,
                        "admin_rewards_id": rewardDataModel.id,
                      };
                      log(
                        "deductPointRequestBody : ${jsonEncode(deductPointRequestBody)}",
                      );
                      DeductUserRewardsPointsModel?
                      deductUserRewardsPointsModel =
                          await authenticationAPIRepository
                              .deductUserRewardsPointsRepo(
                                context: context,
                                deductUserRewardsPointsRepoRequestModel:
                                    deductPointRequestBody,
                              );

                      if(deductUserRewardsPointsModel != null && deductUserRewardsPointsModel.statusCode == 200) {
                        if (context.mounted) {
                          deductAPICallLoader.value = false;
                          update();
                          Navigator.of(context).pop();
                          loadRewardData(noLoader: false);
                        }
                      } else {
                        deductAPICallLoader.value = false;
                        update();
                      }
                    },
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
