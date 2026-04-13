import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/apis/api_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIProviders/rewards_api_provider.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

abstract class IRewardsAPIRepository {
  Future<Map<String, dynamic>?> addBoostsRepo({
    required BuildContext context,
    required Map<String, dynamic> addBoostsRequestModel,
    required bool isCosmicBoost,
  });
}

class RewardsAPIRepository implements IRewardsAPIRepository {
  final IRewardsApiProvider rewardsApiProvider;
  final IUserAuthenticationAPIRepository userAuthenticationAPIRepository;

  RewardsAPIRepository({
    required this.rewardsApiProvider,
    required this.userAuthenticationAPIRepository,
  });

  @override
  Future<Map<String, dynamic>?> addBoostsRepo({
    required BuildContext context,
    required Map<String, dynamic> addBoostsRequestModel,
    required bool isCosmicBoost,
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    final addBoostsResult = await rewardsApiProvider.postAddBoosts(
      isCosmicBoost ? APIConstant.addBoostsAPIEP : APIConstant.addComplimentBoostsAPIEP,
      addBoostsRequestModel,
    );

    if (addBoostsResult.statusCode != null && addBoostsResult.statusCode == 200) {
      log("addBoostsResult.body : ${addBoostsResult.body}");
      return addBoostsResult.body;
    } else if (addBoostsResult.statusCode == 401) {
      if (context.mounted) {
        bool? refreshDone = await userAuthenticationAPIRepository.refreshTokenRepo(context: context);
        if (refreshDone == true) {
          if (context.mounted) {
            return addBoostsRepo(
              context: context,
              addBoostsRequestModel: addBoostsRequestModel,
              isCosmicBoost: isCosmicBoost
            );
          }
        }
      }
      return null;
    } else {
      if (context.mounted) {
        String message = addBoostsResult.body?["detail"] ?? AppConstants.somethingWentWrong.tr;
        MethodConstants.showCustomToastNotification(
          message: message,
          status: 1,
          title: AppConstants.error.tr,
          toastColor: customColors.errorColor!,
          context: context,
        );
      }
      return null;
    }
  }
}
