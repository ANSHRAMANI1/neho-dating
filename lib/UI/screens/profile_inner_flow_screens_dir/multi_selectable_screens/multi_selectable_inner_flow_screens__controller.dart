import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import '../../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';

class MultiSelectableInnerFLowScreensController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  MultiSelectableInnerFLowScreensController({required this.authenticationAPIRepository});

  RxList<String> thingsLikeModelList = <String>[].obs;
  RxList<String> valuePersonModelList = <String>[].obs;
  @override
  void onInit() {

    thingsLikeModelList.value = [
      AppConstants.harryPotter,
      AppConstants.ninetiesKid,
      AppConstants.soundCloud,
      AppConstants.spa,
      AppConstants.selfCare,
      AppConstants.dogs,
      AppConstants.wine,
      AppConstants.ginTonic,
      AppConstants.baking,
      AppConstants.camping,
      AppConstants.museumsGalleries,
      AppConstants.houseParties,
      AppConstants.watchingMovies,
      AppConstants.foodie,
      AppConstants.vegetarian,
      AppConstants.longDrives,
      AppConstants.socialMedia,
      AppConstants.dancing,
      AppConstants.hipHop,
      AppConstants.photography,
      AppConstants.exploreCity,
      AppConstants.socialDevelopment,
      AppConstants.tryingNewThings,
    ];

    valuePersonModelList.value = [
      AppConstants.ambition,
      AppConstants.confidence,
      AppConstants.playfulness,
      AppConstants.empathy,
      AppConstants.generosity,
      AppConstants.kindness,
      AppConstants.openness,
      AppConstants.optimism,
      AppConstants.sassiness,
      AppConstants.leadership,
      AppConstants.curiosity,
      AppConstants.gratitude,
      AppConstants.humility,
      AppConstants.loyalty,
      AppConstants.sarcasm,
      AppConstants.humour,
    ];

    filteredLanguageList.assignAll(languageList);
    myLanguage.value.addListener(() {
      filterLanguages(myLanguage.value.text);
    });

    if(Get.arguments != null && Get.arguments["title"] == AppConstants.hobbies.tr) {
      if(Get.arguments["selected"] is List<String>) {
        selectedHobbiesIndex.value = Get.arguments["selected"];
        update();
      }
    }

    if (Get.arguments != null && Get.arguments["title"] == AppConstants.qualitiesValue.tr) {
      if(Get.arguments["selected"] is List<String>) {
        selectedQualitiesIndex.value = Get.arguments["selected"];
        update();
      }
    }

    // ⭐ ADD THIS BLOCK
    if (Get.arguments != null && Get.arguments["title"] == AppConstants.language.tr) {

      if(Get.arguments["selected"] is List<String>) {
        selectedLanguages.value = Get.arguments["selected"];
        update();
      }
      List selected = List<String>.from(Get.arguments["selected"] ?? []);
      selectedLanguages.clear();

      for (var value in selected) {
        int idx = languageList.indexWhere(
              (lang) => lang.toLowerCase().trim() == value.toLowerCase().trim(),
        );

        if (idx != -1) {
          selectedLanguages.add(languageList[idx]);
        }
      }

      filterLanguages(myLanguage.value.text);
    }
    super.onInit();
  }

  // ---------- HOBBIES ----------
  RxBool showHobbiesError = false.obs;
  RxList<String> selectedHobbiesIndex = <String>[].obs;
  RxBool hobbiesLoader = false.obs;


  // ---------- QUALITIES ----------
  RxBool showQualitiesError = false.obs;
  RxList<String> selectedQualitiesIndex = <String>[].obs;
  RxBool searchLanguage = false.obs;
  RxBool valuesLoader = false.obs;

  // ---- LANGUAGE ----
  Rx<TextEditingController> myLanguage = TextEditingController().obs;
  RxList<String> filteredLanguageList = <String>[].obs;
  Rx<FocusNode> myLanguageFocusNode = FocusNode().obs;
  RxList<String> selectedLanguages = <String>[].obs; // MULTI SELECT

  final GlobalKey<FormState> languageFormKey = GlobalKey<FormState>();
  void filterLanguages(String query) {
    List<String> baseList;

    // 1. Filter normally
    if (query.isEmpty) {
      baseList = List.from(languageList);
    } else {
      baseList = languageList.where((lang) => lang.toLowerCase().contains(query.toLowerCase())).toList();
    }

    // 2. Move selected languages to top
    List<String> selectedOnTop = [];
    List<String> remaining = [];

    for (var lang in baseList) {
      if (selectedLanguages.contains(lang)) {
        selectedOnTop.add(lang);
      } else {
        remaining.add(lang);
      }
    }

    filteredLanguageList.assignAll([...selectedOnTop, ...remaining]);

    update();
  }

  List<String> languageList = [
    "English",
    "Hindi",
    "Gujarati",
    "Marathi",
    "Tamil",
    "Telugu",
    "Kannada",
    "Malayalam",
    "Punjabi",
    "Bengali",
    "Odia",
    "Urdu",
    "Assamese",
    "Konkani",
    "Manipuri",
    "Bodo",
    "Santhali",
    "Kashmiri",
    "Dogri",
    "Sanskrit",
    "Maithili",
    "Rajasthani",
    "Haryanvi",
    "Bhojpuri",
    "Chhattisgarhi",
    "Garhwali",
    "Kumaoni",
    "Ladakhi",

    // World Languages
    "Spanish",
    "French",
    "German",
    "Italian",
    "Portuguese",
    "Russian",
    "Chinese",
    "Japanese",
    "Korean",
    "Thai",
    "Vietnamese",
    "Arabic",
    "Turkish",
    "Persian",
    "Hebrew",
    "Dutch",
    "Swedish",
    "Norwegian",
    "Danish",
    "Finnish",
    "Polish",
    "Czech",
    "Hungarian",
    "Romanian",
    "Greek",
    "Ukrainian",
    "Serbian",
    "Croatian",
    "Bulgarian",
    "Slovak",
    "Slovenian",
    "Lithuanian",
    "Latvian",
    "Estonian",

    // African Languages
    "Swahili",
    "Amharic",
    "Yoruba",
    "Igbo",
    "Zulu",
    "Xhosa",

    // Extra useful languages
    "Filipino",
    "Malay",
    "Indonesian",
    "Nepali",
    "Sinhala",
    "Burmese",
    "Mongolian",

    // Middle East
    "Kurdish",
    "Pashto",
    "Dari",

    // Popular Global Choices
    "Latin",
    "Esperanto",
    "Armenian",
    "Georgian",
    "Albanian",
    "Icelandic",
  ];

  /// 🔘 MULTI SELECT TOGGLE
  void toggleLanguageSelection(String lang) {
    if (selectedLanguages.contains(lang)) {
      selectedLanguages.remove(lang);
    } else {
      selectedLanguages.add(lang);
    }

    filterLanguages(myLanguage.value.text); // reorder after change
    update();
  }

  Rx<AutovalidateMode> nameGenderFormAutoValidateMode = AutovalidateMode.disabled.obs;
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
    if (updateProfileResponseModel != null) {
      afterAPIUpdateProfileResponseModel.value = updateProfileResponseModel!;
      Get.back(result: afterAPIUpdateProfileResponseModel.value);
    } else {
      Get.back(result: false);
    }
    updateProfileLoader.value = false;
    update();
  }
}
