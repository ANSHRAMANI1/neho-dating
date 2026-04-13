import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';

import '../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class ProfileInnerFLowScreensController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ProfileInnerFLowScreensController({required this.authenticationAPIRepository});
  @override
  void onInit() {
    final args = Get.arguments;

    if (args != null && args["title"] != null) {
      final title = args["title"];
      final selected = args["selected"];

      log("Incoming → $title: $selected");

      if (title == AppConstants.gender.tr) {
        genderSelected.assignAll([(selected ?? AppConstants.maleText.tr)]);

      } else if (title == AppConstants.height.tr) {
        if (selected != null && selected.toString().isNotEmpty) {
          // log(" User selected height detail ===>${selected.toString().substring(0,3)}");
          selectedHeight.value = int.tryParse(selected.toString().substring(0,3)) ?? 159;
        }

      } else if (title == AppConstants.exercise.tr) {
        exerciseSelected.assignAll([(selected ?? exerciseOptions.first.tr)]);

      } else if (title == AppConstants.drinking.tr) {
        drinkingSelected.assignAll([(selected ?? drinkingOptions.first.tr)]);

      } else if (title == AppConstants.smoking.tr) {
        smokingSelected.assignAll([(selected ?? smokingOptions.first)]);

      } else if (title == AppConstants.lookingFor.tr) {

        lookingForSelected.clear();  // reset first

        if (selected is List) {
          lookingForSelected.assignAll(selected.cast<String>());
        }
        else if (selected is String && selected.isNotEmpty) {
          lookingForSelected.assign(selected);
        }

        // REMOVE invalid values like “aaa”
        lookingForSelected.removeWhere(
              (item) => !lookingForOptions.contains(item),
        );

        lookingForSelected.refresh();
      }
    else if (title == AppConstants.kids.tr) {
        kidsSelected.assignAll([(selected ?? kidsOptions.first)]);

      } else if (title == AppConstants.haveKids.tr) {
        haveKidsSelected.assignAll([(selected ?? haveKidsOptions.first)]);

      } else if (title == AppConstants.starSign.tr) {
        starSignSelected.assignAll([(selected ?? starSignOptions.first)]);
        log("User star sign selected data ==> $selected");
        starSignSelected.add(selected);
        update();
      } else if (title == AppConstants.religion.tr) {
        religionSelected.assignAll([(selected ?? religionOptions.first)]);
      }
    }


    super.onInit();
  }




  ///Drinking,

  List<String> drinkingOptions = [
    AppConstants.yesDrinkText,
    AppConstants.drinkSometimesText,
    AppConstants.rarelyDrinkText,
    AppConstants.noDrinkText,
  ];
  RxList<String> drinkingSelected = [AppConstants.yesDrinkText].obs;

  void updateDrinking(String value) {
    drinkingSelected.assignAll([value]);
    update();
  }




  ///Smoking,

  List<String> smokingOptions = [
    AppConstants.smokeSometimeText,
    AppConstants.noSmokeText,
    AppConstants.yesSmokeText,
    AppConstants.tryingQuitText,
  ];
  RxList<String> smokingSelected = [AppConstants.smokeSometimeText].obs;

  void updateSmoking(String value) {
    smokingSelected.assignAll([value]);
    update();
  }




  ///Exercise,

  List<String> exerciseOptions = [
    AppConstants.everydayText,
    AppConstants.oftenText,
    AppConstants.sometimesText,
    AppConstants.neverText,
  ];
  RxList<String> exerciseSelected = [AppConstants.everydayText].obs;

  void updateExercise(String value) {
    exerciseSelected.assignAll([value]);
    update();
  }




  ///Gender,

  List<String> genderOptions = [AppConstants.maleText, AppConstants.femaleText, AppConstants.nonBinaryText];
  RxList<String> genderSelected = [AppConstants.maleText].obs;

  void updateGender(String value) {
    genderSelected.assignAll([value]);
    update();
  }





  ///Looking for,

  List<String> lookingForOptions = [
    AppConstants.longTermRelationshipText,
    AppConstants.lifePartnerText,
    AppConstants.funCasualDatesText,
    AppConstants.newFriendsText,
    AppConstants.stillFigureOutText,
  ];
  RxList<String> lookingForSelected = <String>[].obs;

  void updateLookingFor(String value) {
    if (lookingForSelected.contains(value)) {
      lookingForSelected.remove(value);
    } else {
      lookingForSelected.add(value);
    }

    lookingForSelected.refresh(); // important for getx
    update();
  }





  ///Kids,

  List<String> kidsOptions = [
    AppConstants.notWantsKidsText,
    AppConstants.openToKidsText,
    AppConstants.wantKidsText,
    AppConstants.notSureText,
  ];
  RxList<String> kidsSelected = [AppConstants.notWantsKidsText].obs;

  void updateKids(String value) {
    kidsSelected.assignAll([value]);
    update();
  }






  ///Have kids,

  List<String> haveKidsOptions = [
    AppConstants.haveKidsText,
    AppConstants.notHaveKidsText,
  ];
  RxList<String> haveKidsSelected = [AppConstants.haveKidsText].obs;

  void updateHaveKids(String value) {
    haveKidsSelected.assignAll([value]);
    update();
  }






  ///Star sign,

  List<String> starSignOptions =[
    AppConstants.ariesText,
    AppConstants.leoText,
    AppConstants.sagittariusText,
    AppConstants.taurusText,
    AppConstants.virgoText,
    AppConstants.capricornText,
    AppConstants.geminiText,
    AppConstants.libraText,
    AppConstants.aquariusText,
    AppConstants.cancerText,
    AppConstants.scorpioText,
    AppConstants.piscesText,
  ];
  RxList<String> starSignSelected = [AppConstants.aries].obs;

  void updateStarSign(String value) {
    starSignSelected.assignAll([value]);
    update();
  }





  /// Religion,

  List<String> religionOptions = [
    AppConstants.agnostic,
    AppConstants.atheist,
    AppConstants.buddhist,
    AppConstants.catholic,
    AppConstants.christian,
    AppConstants.hindu,
    AppConstants.jain,
    AppConstants.jewish,
  ];

  RxList<String> religionSelected = [AppConstants.agnostic].obs;

  void updateReligion(String value) {
    religionSelected.assignAll([value]);
    update();
  }





  /// Height

  RxInt selectedHeight = 159.obs;


  RxBool updateProfileLoader = false.obs;

  UserDataModel? updateProfileResponseModel;
  Rx<UserDataModel> afterAPIUpdateProfileResponseModel = UserDataModel().obs;

  callUpdateProfileAPI({required BuildContext context, required Map<String, dynamic> updateProfileRequestModel}) async {
    updateProfileLoader.value = true;
    update();

    updateProfileResponseModel = await authenticationAPIRepository.updateProfileModelRepo(
      context: context,
      updateProfileRequestModel: updateProfileRequestModel,
    );
    log("user updated profile response ===> ${jsonEncode(updateProfileResponseModel)}");

    if (updateProfileResponseModel != null) {
      afterAPIUpdateProfileResponseModel.value = updateProfileResponseModel!;
      log("user updated profile response ===> ${jsonEncode(updateProfileResponseModel)}");
      Get.back(result: afterAPIUpdateProfileResponseModel.value);
    }else{
      Get.back(result: false);
    }
    updateProfileLoader.value = false;
    update();
  }



















  Rx<AutovalidateMode> nameGenderFormAutoValidateMode = AutovalidateMode.disabled.obs;
}
