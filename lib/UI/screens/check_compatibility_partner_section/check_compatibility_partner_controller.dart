import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/search_users_response_model.dart';

class CheckCompatibilityPartnerController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  CheckCompatibilityPartnerController({
    required this.authenticationAPIRepository,
  });

  Rx<TextEditingController> searchUserController = TextEditingController().obs;
  Rx<FocusNode> searchFocusNode = FocusNode().obs;
  RxBool showCloseIcon = false.obs;

  SearchUsersResponseModel? searchUsersResponseModel;
  Rx<SearchUsersResponseModel> afterAPISearchUsersResponseModel =
      SearchUsersResponseModel().obs;
  RxBool apiCallLoader = false.obs;
  RxBool noDataFound = false.obs;
  RxList<SearchUserModel> searchUserModelList = <SearchUserModel>[].obs;

  @override
  void onInit() {
    update();
    super.onInit();
  }

  getSearchResultResponse({required String query}) async {
    if (searchUserModelList.isEmpty) {
      apiCallLoader.value = true;
      update();
    }

    searchUsersResponseModel = await authenticationAPIRepository
        .getSearchUsersRepo(
          context: Get.context!,
          paramString: "?query=$query&limit=20",
        );

    if (searchUsersResponseModel != null) {
      afterAPISearchUsersResponseModel.value = searchUsersResponseModel!;

      if (afterAPISearchUsersResponseModel.value.users != null &&
          afterAPISearchUsersResponseModel.value.users!.isNotEmpty) {
        apiCallLoader.value = false;
        noDataFound.value = false;
        update();

        searchUserModelList.value = afterAPISearchUsersResponseModel.value.users!;
        update();
      } else {
        apiCallLoader.value = false;
        noDataFound.value = true;
        update();
      }
    } else {
      apiCallLoader.value = false;
      noDataFound.value = true;
      update();
    }
  }
}
