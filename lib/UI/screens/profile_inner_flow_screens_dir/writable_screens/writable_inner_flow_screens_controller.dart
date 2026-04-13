

import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';


import '../../../../infrastructure/commons/constants/app_constants.dart';
import '../../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';


class WritableInnerFLowScreensController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  WritableInnerFLowScreensController({required this.authenticationAPIRepository});
  @override
  void onInit() {
    myOpeningMove.value.addListener(() {
      final text = myOpeningMove.value.text;

      if (!openingMoveOptions.contains(text)) {
        if (openingMoveSelected.isNotEmpty) {
          openingMoveSelected.clear();
          update();
        }
      }
    });

    final args = Get.arguments;
    if (args != null && args["title"] != null) {
      final title = args["title"];
      final selected = args["selected"];

      if (title == AppConstants.openingMove.tr) {
        if (selected != null && selected.toString().isNotEmpty) {
          myOpeningMove.value.text = selected.toString().tr;

          if (openingMoveOptions.contains(selected)) {
            openingMoveSelected.assignAll([selected]);
          } else {
            openingMoveSelected.clear();
          }
        }
      }
    }

    if(args != null && args['user_profile'] != null){
      getUserProfileDetail = args['user_profile'];
      myBio.value.text = getUserProfileDetail?.bio ?? "";
      myJob.value.text = getUserProfileDetail?.work?.companyName ?? "";
      myBusiness.value.text = getUserProfileDetail?.work?.workRole ?? "";
      mySchool.value.text = getUserProfileDetail?.education?.collegeName ?? "";
      passingYear.value.text = getUserProfileDetail?.education?.passingYear ?? "";
      myLocation.value.text = getUserProfileDetail?.currentLocation?.location ?? "";
      log("Get current user profile detail ==>${myLocation.value.text}");
    }
    // filteredCityList.assignAll(cityList);
    //
    //  myLocation.value.addListener(() {
    //     filterCities(myLocation.value.text);
    //   });
    super.onInit();
  }



  ///bio
  Rx<TextEditingController> myBio = TextEditingController().obs;
  Rx<FocusNode> myBioFocusNode = FocusNode().obs;
  final GlobalKey<FormState> bioFormKey = GlobalKey<FormState>();
  UserDataModel? getUserProfileDetail;




  ///location
  Rx<TextEditingController> myLocation = TextEditingController().obs;
  double? placeLat;
  double? placeLong;
  Rx<FocusNode> myLocationFocusNode = FocusNode().obs;
  final GlobalKey<FormState> locationFormKey = GlobalKey<FormState>();




  ///education
  Rx<TextEditingController> mySchool = TextEditingController().obs;
  Rx<TextEditingController> passingYear = TextEditingController().obs;
  Rx<FocusNode> mySchoolFocusNode = FocusNode().obs;
  Rx<FocusNode> passingYearFocusNode = FocusNode().obs;
  final GlobalKey<FormState> educationFormKey = GlobalKey<FormState>();





  ///work
  Rx<TextEditingController> myJob = TextEditingController().obs;
  Rx<TextEditingController> myBusiness = TextEditingController().obs;
  Rx<FocusNode> myJobFocusNode = FocusNode().obs;
  Rx<FocusNode> myBusinessFocusNode = FocusNode().obs;
  final GlobalKey<FormState> workFormKey = GlobalKey<FormState>();




  ///opening move
  Rx<TextEditingController> myOpeningMove = TextEditingController().obs;
  RxString selectedValue = "".obs;
  Rx<FocusNode> myOpeningMoveNode = FocusNode().obs;
  final GlobalKey<FormState> openingMoveFormKey = GlobalKey<FormState>();
  List<String> openingMoveOptions = [
    AppConstants.firstQuestionText,
    AppConstants.secondQuestionText,
    AppConstants.thirdQuestionText,
    AppConstants.fourthQuestionText,
    AppConstants.fifthQuestionText,
    AppConstants.sixthQuestionText,
    AppConstants.seventhQuestionText,
    AppConstants.eighthQuestionText,
    AppConstants.ninthQuestionText,
    AppConstants.tenthQuestionText,
    AppConstants.eleventhQuestionText,

  ];
  RxList<String> openingMoveSelected = <String>[].obs;


  void updateOpeningMove(String value) {
    selectedValue.value = value;
    myOpeningMove.value.text = value.tr;
    update();
    openingMoveSelected.assignAll([value]);
    update();

  }







  Rx<AutovalidateMode> nameGenderFormAutoValidateMode = AutovalidateMode.disabled.obs;
  RxBool updateProfileLoader = false.obs;

  UserDataModel? updateProfileResponseModel;
  Rx<UserDataModel> afterAPIUpdateProfileResponseModel =
      UserDataModel().obs;


  callUpdateProfileAPI({required BuildContext context,required Map<String, dynamic> updateProfileRequestModel}) async {
    updateProfileLoader.value = true;
    update();

    updateProfileResponseModel = await authenticationAPIRepository
        .updateProfileModelRepo(
      context: context,
      updateProfileRequestModel: updateProfileRequestModel,
    );

    if (updateProfileResponseModel != null) {

      afterAPIUpdateProfileResponseModel.value =
      updateProfileResponseModel!;
      log("User location data 00 ===> ${jsonEncode(afterAPIUpdateProfileResponseModel.value)}");

      Get.back(result: afterAPIUpdateProfileResponseModel.value);
    }else{
      Get.back(result: false);
    }updateProfileLoader.value = false;
    update();
  }





}
