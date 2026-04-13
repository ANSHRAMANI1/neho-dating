import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/login_response_model.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/infrastructure/shared/shared_preference_service.dart';

class FilterInterestsController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;

  FilterInterestsController({required this.authenticationAPIRepository});

  RxBool apiLoader = false.obs;
  RxList<String> newSelectedInterests = <String>[].obs;
  RxList<String> interestsList = [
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
  ].obs;

  RxBool showInterestsError = false.obs;
  Rx<UserDataModel> userDataModel = UserDataModel().obs;
  RxBool updateProfile = false.obs;

  @override
  void onInit() {
    getProfileData();
    super.onInit();
  }

  getProfileData() async {

    String? userDetail = await SharedPreferenceService.getUserDetail;

    if(userDetail != null) {
      userDataModel.value = userDataModelFromJson(userDetail);
      newSelectedInterests.value = userDataModel.value.interests!;
      update();
    }

  }

}