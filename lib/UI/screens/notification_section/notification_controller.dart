import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/get_notification_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/notification_response_model.dart';

class NotificationController extends GetxController {

  IUserAuthenticationAPIRepository authenticationAPIRepository;

  NotificationController({required this.authenticationAPIRepository});

  RxBool noData = false.obs;
  RxBool apiLoader = true.obs;
  RxBool getNotificationLoader=false.obs;
  RxString nextCursor = ''.obs;
  Rx<NotificationResponseModel> notificationResponseModel = NotificationResponseModel().obs;
  RxList<NotificationData> notificationList = <NotificationData>[].obs;

  @override
  void onInit() {
    // loadNotificationJson();
    getNotification(context: Get.context!);
    update();
    super.onInit();
  }
  late ScrollController notificationScrollController;
  void onScroll() {
    if (!notificationScrollController.hasClients) {return;}
    final position = notificationScrollController.position;
    if (position.pixels >= position.maxScrollExtent - 100) {
      if (!getNotificationLoader.value && nextCursor.value.isNotEmpty) {
        getNotification(context: Get.context!);
      }
    }
  }
  String getDayLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    final notificationDate = DateTime(date.year, date.month, date.day);

    if (notificationDate == today) {
      return "Today";
    } else if (notificationDate == yesterday) {
      return "Yesterday";
    } else if (now.difference(notificationDate).inDays < 7) {
      return "Last Week";
    } else if (now.difference(notificationDate).inDays < 30) {
      return "Last Month";
    } else {
      return "Earlier";
    }
  }

  GetNotificationResponseModel? getNotificationResponseModel;
  Rx<GetNotificationResponseModel?> afterGetNotificationResponseModel=GetNotificationResponseModel().obs;
  getNotification({required BuildContext context}) async {
    if (getNotificationLoader.value || nextCursor.value.isEmpty) {
      return;
    }
    getNotificationLoader.value=true;
    update();
    getNotificationResponseModel = await authenticationAPIRepository.getNotificationsCallRepo(
      context: context,  cursor: nextCursor.value,
      limit: 20,
    );
    if (getNotificationResponseModel == null) {
      getNotificationLoader.value = false;
      update();
      return;
    }else{
      nextCursor.value= getNotificationResponseModel!.nextCursor!;
      update();
    }
    afterGetNotificationResponseModel.value = getNotificationResponseModel!;
    getNotificationLoader.value = false;
    update();
  }

  loadNotificationJson() async {
    apiLoader.value = true;
    update();
    final String response = await rootBundle.loadString(
      'assets/jsons/notifications_data.json',
    );

    if (response.isNotEmpty) {
      notificationResponseModel.value = NotificationResponseModel.fromJson(
        jsonDecode(response),
      );
      notificationList.value =
          notificationResponseModel.value.notificationList!;
      if (notificationList.isNotEmpty) {
        noData.value = false;
        apiLoader.value = false;
        update();
      } else {
        noData.value = true;
        apiLoader.value = false;
        update();
      }
    }
  }
}
