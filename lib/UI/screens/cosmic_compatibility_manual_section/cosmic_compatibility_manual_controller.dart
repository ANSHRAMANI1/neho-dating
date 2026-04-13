import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/get_compare_match_list_response_model.dart' show Datum;
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/partner_compatibility_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/save_compare_match_response_model.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class CosmicCompatibilityManualController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;

  CosmicCompatibilityManualController({required this.authenticationAPIRepository});

  Rx<PartnerCompatibilityResponseModel> partnerCompatibilityResponseModel = PartnerCompatibilityResponseModel().obs;
  Rx<CompatibilityDimensions> compatibilityDimensionsValue = CompatibilityDimensions().obs;
  RxBool loader = true.obs;
  RxBool saveCompareMatchLoader = false.obs;
  RxBool backFromHistory = false.obs;
  SaveCompareMatchResponseModel? getSaveCompareMatchResponseModel;
  Rx<SaveCompareMatchResponseModel> afterAPIGetSaveCompareMatchResponseModel = SaveCompareMatchResponseModel().obs;

  @override
  void onInit() {
    super.onInit();
    log("🔵 CosmicCompatibilityManualController onInit called");
    loadData();
  }
  void loadData() {
    log("🔄 Loading data with arguments: ${Get.arguments.runtimeType}");

    if (Get.arguments != null) {
      if (Get.arguments is PartnerCompatibilityResponseModel) {
        log("✅ Received PartnerCompatibilityResponseModel");
        partnerCompatibilityResponseModel.value = Get.arguments as PartnerCompatibilityResponseModel;

        if (partnerCompatibilityResponseModel.value.compatibilityDimensions != null) {
          compatibilityDimensionsValue.value = partnerCompatibilityResponseModel.value.compatibilityDimensions!;
        }
        log("args partnerCompatibilityResponseModel : ${partnerCompatibilityResponseModelToJson(partnerCompatibilityResponseModel.value)}");
        loader.value = false;
        update();

      } else if (Get.arguments is Datum) {
        log("✅ Received Datum from comparing history");

        Datum datumData = Get.arguments as Datum;

        log("📦 Datum data - Name: ${datumData.matchedUser?.name}, Gender: ${datumData.matchedUser?.gender}");

        partnerCompatibilityResponseModel.value = PartnerCompatibilityResponseModel(
          currentUser: User(
            profileUrl: datumData.currentUser?.profileUrl,
            name: datumData.currentUser?.name,
            dateOfBirth: datumData.currentUser?.dateOfBirth,
            birthTime: datumData.currentUser?.birthTime,
            placeOfBirth: datumData.currentUser?.placeOfBirth,
            gender: datumData.currentUser?.gender,
          ),
          matchedUser: User(
            profileUrl: datumData.matchedUser?.profileUrl,
            name: datumData.matchedUser?.name,
            dateOfBirth: datumData.matchedUser?.dateOfBirth,
            birthTime: datumData.matchedUser?.birthTime,
            placeOfBirth: datumData.matchedUser?.placeOfBirth,
            gender: datumData.matchedUser?.gender,
          ),
          compatibilityDimensions: CompatibilityDimensions(
            energyAlignment: datumData.compatibilityDimensions?.energyAlignment,
            magneticConnection: datumData.compatibilityDimensions?.magneticConnection,
            cosmicTiming: datumData.compatibilityDimensions?.cosmicTiming,
            passionIntimacy: datumData.compatibilityDimensions?.passionIntimacy,
            mindHarmony: datumData.compatibilityDimensions?.mindHarmony,
            lifeRhythms: datumData.compatibilityDimensions?.lifeRhythms,
            heartSync: datumData.compatibilityDimensions?.heartSync,
            wellnessVitality: datumData.compatibilityDimensions?.wellnessVitality,
          ),
          averageCompatibility: datumData.averageCompatibility,
        );

        if (partnerCompatibilityResponseModel.value.compatibilityDimensions != null) {
          compatibilityDimensionsValue.value = partnerCompatibilityResponseModel.value.compatibilityDimensions!;
        }

        log("✅ Converted to PartnerCompatibilityResponseModel: ${partnerCompatibilityResponseModelToJson(partnerCompatibilityResponseModel.value)}");
        backFromHistory.value=true;
        loader.value = false;
        update();

      } else if (Get.arguments is String) {
        log("✅ Received String (userId)");
        String matchedUserId = Get.arguments as String;
        callCompatibilityPartnerAPI(matchedUserId: matchedUserId, context: Get.context!);
      } else {
        log("❌ Unknown argument type: ${Get.arguments.runtimeType}");
        loader.value = false;
        update();
      }
    } else {
      log("❌ No arguments received");
      loader.value = false;
      update();
    }
  }

  String getDimensionIllustration({String? name}) {

    if(name != null) {

      if(name == "Energy Alignment") {
        return ImageConstants.energyAlignmentIcon;
      } else if(name == "Magnetic Connection") {
        return ImageConstants.magneticConnectionIcon;
      } else if(name == "Cosmic Timing") {
        return ImageConstants.cosmicTimingIcon;
      } else if(name == "Passion & Intimacy") {
        return ImageConstants.passionIntimacyIcon;
      } else if(name == "Mind Harmony") {
        return ImageConstants.mindHarmonyIcon;
      } else if(name == "Life Rhythms") {
        return ImageConstants.lifeRhythmsIcon;
      } else if(name == "Heart Sync") {
        return ImageConstants.heartSyncIcon;
      } else if(name == "Wellness & Vitality") {
        return ImageConstants.wellnessVitalityIcon;
      } else {
        return ImageConstants.energyAlignmentIcon;
      }
    } else {
      return ImageConstants.energyAlignmentIcon;
    }

  }
  saveCompareMatchAPI({required BuildContext context,
    required Map<String, dynamic> saveCompareMatchRequestModel
  }) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    saveCompareMatchLoader.value = true;
    update();

    final getSaveCompareMatchResponseModel = await authenticationAPIRepository
        .saveCompareMatchRepo(
      context: context,
      saveCompareMatchRequestModel:
      saveCompareMatchRequestModel,
    );

    if (getSaveCompareMatchResponseModel == null) {
      saveCompareMatchLoader.value = false;
      update();
      return;
    }

    afterAPIGetSaveCompareMatchResponseModel.value = getSaveCompareMatchResponseModel;

    if (context.mounted&& getSaveCompareMatchResponseModel.message=="Compare match saved successfully") {

      MethodConstants.showCustomToastNotification(
        message: getSaveCompareMatchResponseModel.message.toString(),
        status: 0,
        title: AppConstants.successText.tr,
        toastColor: customColors.successColor!,
        context: context,
      );
      // Get.delete<CosmicCompatibilityManualController>(force: true);
      Get.toNamed(RoutesConstants.comparingHistoryScreen);
    }

    saveCompareMatchLoader.value = false;
    update();

  }
  Color getColorPercentWise({required int percentage, required BuildContext context}) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    if(percentage <= 33) {
      return customColors.errorColor!;
    } else if(percentage > 33 && percentage < 66) {
      return customColors.warningColor!;
    } else if(percentage >= 66) {
      return customColors.successColor!;
    } else {
      return Colors.transparent;
    }


  }

  callCompatibilityPartnerAPI({required String matchedUserId, required BuildContext context}) async {
    loader.value = true;
    update();

    String? userDetail = await SharedPreferenceService.getUserDetail;
    if (userDetail != null) {
      if (context.mounted) {
        UserDataModel userDataModel = userDataModelFromJson(userDetail);
        Map<String, dynamic> manualCompatibilityRequest = {
          "current_user_id": "${userDataModel.id}",
          "matched_user_id": matchedUserId,
        };
        log(
          "manualCompatibilityRequest : ${jsonEncode(manualCompatibilityRequest)}",
        );
        PartnerCompatibilityResponseModel? partnerCompatibilityResponseModelM =
        await authenticationAPIRepository
            .cosmicCompatibilityCompareRepo(
          context: context,
          cosmicCompatibilityCompareRequestModel:
          manualCompatibilityRequest,
        );
        if (partnerCompatibilityResponseModelM != null) {
          partnerCompatibilityResponseModel.value =
          partnerCompatibilityResponseModelM;
          log(
            " partnerCompatibilityResponseModel : ${partnerCompatibilityResponseModelToJson(partnerCompatibilityResponseModel.value)} ",
          );

          if(partnerCompatibilityResponseModel.value.compatibilityDimensions != null) {
            compatibilityDimensionsValue.value = partnerCompatibilityResponseModel.value.compatibilityDimensions!;
          }
          loader.value = false;
          update();
        } else {
          loader.value = false;
          update();
        }
      } else {
        loader.value = false;
        update();
      }
    } else {
      loader.value = false;
      update();
    }
  }
  @override
  void onClose() {
    log("🔴 CosmicCompatibilityManualController onClose called");
    super.onClose();
  }

}