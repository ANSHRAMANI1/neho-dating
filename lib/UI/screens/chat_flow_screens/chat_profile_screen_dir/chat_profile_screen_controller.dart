import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/screens/chat_flow_screens/chat_home_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';

import 'package:neho_app/infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import 'package:neho_app/infrastructure/models/responses/conversations_detail_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/media_data_response_model.dart';
import 'package:neho_app/infrastructure/models/responses/report_response_model.dart';
import 'package:permission_handler/permission_handler.dart';


class ChatProfileScreenController extends GetxController with GetSingleTickerProviderStateMixin {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  ChatProfileScreenController({required this.authenticationAPIRepository});

  ChatHomeScreenController? get _chatHomeController {
    try {
      return Get.find<ChatHomeScreenController>();
    } catch (e) {
      log("⚠️ ChatHomeController not found: $e");
      return null;
    }
  }
  RxBool hasAudioPermission = false.obs;
  RxBool hasVideoPermission = false.obs;
  RxInt currentChatDataTypeTab = 0.obs;
  String conversationId = "";
  RxBool block=false.obs;
  RxBool muteConversationLoader = false.obs;
  RxBool reportUserLoader = false.obs;
  RxBool conversationsDetailLoader = false.obs;
  RxBool mediaListDataLoader = false.obs;
  RxBool unMuteConversationLoader = false.obs;
  RxBool disappearingMessagesLoader = false.obs;
  RxBool unBlockUserLoader = false.obs;
  RxBool unMatchLoader = false.obs;
  RxBool addFavoritesLoader = false.obs;
  RxBool blockUserLoader = false.obs;
  RxBool removeFavoritesLoader = false.obs;

  TextEditingController reportDes=TextEditingController();
  FocusNode reportNode=FocusNode();



  List<String> notificationsList = [
    AppConstants.notificationsOption1.tr,
    AppConstants.notificationsOption2.tr,
    AppConstants.notificationsOption3.tr,
    AppConstants.notificationsOption4.tr,];
  RxList<String> notificationSelected = <String>[].obs;

  List<String> reportsList = [
    AppConstants.reportsOption1.tr,
    AppConstants.reportsOption2.tr,
    AppConstants.reportsOption3.tr,
    AppConstants.reportsOption4.tr,
    AppConstants.reportsOption5.tr,
    ];
  RxList<String> reportSelected = <String>[].obs;
  List<String> mediaVisibilityList = [AppConstants.mediaVisibilityOption1.tr, AppConstants.mediaVisibilityOption2.tr];
  RxList<String> mediaVisibilitySelected = <String>[].obs;
  List<String> disappearingMessagesList = [
    AppConstants.disappearingMessagesOption1.tr,
    AppConstants.disappearingMessagesOption2.tr,
    AppConstants.disappearingMessagesOption3.tr,
    AppConstants.disappearingMessagesOption4.tr,
    AppConstants.disappearingMessagesOption5.tr,];
  RxList<String> disappearingMessagesSelected = <String>[].obs;
  ConversationsDetailResponseModel? getConversationsDetailDataResponseModel;
  Rx<ConversationsDetailResponseModel> afterAPIGetConversationsDetailDataResponseModel = ConversationsDetailResponseModel().obs;
  MediaListResponseModel? getMediaListDataResponseModel;
  MediaListResponseModel? fileMediaListDataResponseModel;
  MediaListResponseModel? imageMediaListDataResponseModel;
  MediaListResponseModel? videoMediaListDataResponseModel;
  MediaListResponseModel? audioMediaListDataResponseModel;
  Rx<MediaListResponseModel> afterAPIGetMediaListDataResponseModel = MediaListResponseModel().obs;
  RxMap<String, dynamic> afterAPIMuteConversationResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? muteConversationResponseModel;
  RxMap<String, dynamic> afterAPIUnMuteConversationResponseModel = <String, dynamic>{}.obs;
  ReportResponseModel? reportUserResponseModel;
  Rx<ReportResponseModel?> afterAPIReportUserResponseModel = ReportResponseModel().obs;
  Map<String, dynamic>? unMuteConversationResponseModel;
  RxMap<String, dynamic> afterAPIDisappearingMessagesResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? disappearingMessagesResponseModel;
  RxMap<String, dynamic> afterAPIUnBlockUserResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? unBlockUserResponseModel;
  RxMap<String, dynamic> afterAPIUnMatchResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? unMatchResponseModel;
  RxMap<String, dynamic> afterAPIAddFavoritesResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? addFavoritesResponseModel;
  Map<String, dynamic>? blockUserResponseModel;
  RxMap<String, dynamic> afterAPIBlockUserResponseModel = <String, dynamic>{}.obs;
  RxMap<String, dynamic> afterAPIRemoveFavoritesResponseModel = <String, dynamic>{}.obs;
  Map<String, dynamic>? removeFavoritesResponseModel;


  @override
  void onInit() {
    if (Get.arguments != null && Get.arguments["conversationId"] != null) {
      conversationId = Get.arguments["conversationId"];
      getConversationsDetailDataAPI(context: Get.context!, conversationId: conversationId,onItBy: true);
      getMediaListDataAPI(context: Get.context!, conversationId: conversationId,fileType: "file");
      getMediaListDataAPI(context: Get.context!, conversationId: conversationId,fileType: "image");
      getMediaListDataAPI(context: Get.context!, conversationId: conversationId,fileType: "video");
      getMediaListDataAPI(context: Get.context!, conversationId: conversationId,fileType: "audio");
    }
    update();

    super.onInit();
  }
  String formatNotificationDate(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString).toLocal();

      return DateFormat('hh:mm a,dd MMM ' ).format(dateTime);
    } catch (e) {
      return dateString;
    }
  }
  void updateNotification(String value,BuildContext context) {
    notificationSelected.assignAll([value]);
    Get.back();

    update();


    update();
    if(value==AppConstants.notificationsOption1.tr) {
      unMuteConversationAPI(context: context, conversationId: conversationId);
    }else if(value==AppConstants.notificationsOption2.tr){
    muteConversationAPI(context: context, conversationId: conversationId,duration: "8_hours");}else if(value==AppConstants.notificationsOption3.tr){
    muteConversationAPI(context: context, conversationId: conversationId,duration: "1_week");}else if(value==AppConstants.notificationsOption4.tr){
    muteConversationAPI(context: context, conversationId: conversationId,duration:"always" );}
  }

  void updateMediaVisibility(String value) {
    mediaVisibilitySelected.assignAll([value]);
    Get.back();

    update();
  }
  void updateReport(String value,BuildContext context) {
    reportSelected.assignAll([value]);
    Get.back();
reportUserAPI(context: context, userId: getConversationsDetailDataResponseModel!.otherUserId!, message: value);
    update();
  }

  void toggleFavorite({required BuildContext context}) {
    final model = getConversationsDetailDataResponseModel;
    if (model == null) return;

    final bool isFav = model.isFavorite ?? false;


    model.isFavorite = !isFav;
    update();

    if (!isFav) {
      addFavoritesConversationAPI(
        context: context,
        conversationId: model.conversationId!,
      );
    } else {
      removeFavoritesAPI(
        context: context,
        conversationId: model.conversationId!,
      );
    }
  }

  Future<void> checkCallPermissions() async {
    try {
      final micStatus = await Permission.microphone.status;
      hasAudioPermission.value = micStatus.isGranted;

      final cameraStatus = await Permission.camera.status;
      hasVideoPermission.value = micStatus.isGranted && cameraStatus.isGranted;

      log("✅ Audio Permission: $hasAudioPermission");
      log("✅ Video Permission: $hasVideoPermission");
    } catch (e) {
      hasAudioPermission.value = false;
      hasVideoPermission.value = false;
    }
  }

  void updateDisappearingMessages(String value,BuildContext context) {
    disappearingMessagesSelected.assignAll([value]);

    Get.back();
    final String apiDuration =
    value.trim().toLowerCase().replaceAll(' ', '_');

    update();
    disappearingMessagesAPI(context: context, conversationId: conversationId,duration: apiDuration);

  }

  getConversationsDetailDataAPI({required BuildContext context, required String conversationId, required bool onItBy}) async {
    conversationsDetailLoader.value = onItBy==true?true:false;
    update();

    getConversationsDetailDataResponseModel = await authenticationAPIRepository.getConversationsDetailDataRepo(
      context: context,
      conversationId: conversationId,
    );
    if (getConversationsDetailDataResponseModel != null) {
      afterAPIGetConversationsDetailDataResponseModel.value = getConversationsDetailDataResponseModel!;
      conversationsDetailLoader.value = false;
      block.value=getConversationsDetailDataResponseModel!.isBlocked!;
      update();
    }
  }

  getMediaListDataAPI({required BuildContext context, required String conversationId,required String fileType}) async {
    mediaListDataLoader.value = true;
    update();

    getMediaListDataResponseModel = await authenticationAPIRepository.getMediaListDataRepo(
      context: context,
      conversationId: conversationId,fileType: fileType
    );
    if (getMediaListDataResponseModel != null) {
      if(getMediaListDataResponseModel!.mediaType=="file") {fileMediaListDataResponseModel=getMediaListDataResponseModel;}else
      if(getMediaListDataResponseModel!.mediaType=="image") {imageMediaListDataResponseModel=getMediaListDataResponseModel;}else
      if(getMediaListDataResponseModel!.mediaType=="video") {videoMediaListDataResponseModel=getMediaListDataResponseModel;}else
      if(getMediaListDataResponseModel!.mediaType=="audio") {audioMediaListDataResponseModel=getMediaListDataResponseModel;}

      afterAPIGetMediaListDataResponseModel.value = getMediaListDataResponseModel!;
      mediaListDataLoader.value = false;

      update();
    }
  }

  muteConversationAPI({required BuildContext context, required String conversationId, required String duration}) async {

    muteConversationLoader.value = true;
    update();

    muteConversationResponseModel = await authenticationAPIRepository.muteConversationCallRepo(
      context: context,
      conversationId: conversationId,
      muteConversationCallRequestModel: {"duration": duration},
    );

    if (muteConversationResponseModel != null) {
      afterAPIMuteConversationResponseModel.value = muteConversationResponseModel!;

      log("afterAPIMuteConversationResponseModel : ${jsonEncode(afterAPIMuteConversationResponseModel)}");

      muteConversationLoader.value = false;
      if(context.mounted){
        getConversationsDetailDataAPI(context: context,conversationId: conversationId,onItBy: false);
        update();
      }
    } else {
      muteConversationLoader.value = false;
      update();
    }
  }
  reportUserAPI({required BuildContext context, required String userId, required String message}) async {

    reportUserLoader.value = true;
    update();

    reportUserResponseModel = await authenticationAPIRepository.reportsUserDataRepo(
      context: context,
      reportsUserRequestModel: {
        "report_message": message,
        "reported_user_id": userId
      },
    );

    if (reportUserResponseModel != null) {
      afterAPIReportUserResponseModel.value = reportUserResponseModel!;

      log("afterAPIReportUserResponseModel : ${jsonEncode(afterAPIReportUserResponseModel)}");

      reportUserLoader.value = false;
      if(context.mounted) {
        getConversationsDetailDataAPI(context: context,conversationId: conversationId,onItBy: false);
        update();
      }
    } else {
      reportUserLoader.value = false;
      update();
    }
  }

  unMuteConversationAPI({required BuildContext context, required String conversationId}) async {

    unMuteConversationLoader.value = true;
    update();

    unMuteConversationResponseModel = await authenticationAPIRepository.unMuteConversationCallRepo(context: context, conversationId: conversationId);

    if (unMuteConversationResponseModel != null) {
      afterAPIUnMuteConversationResponseModel.value = unMuteConversationResponseModel!;

      log("afterAPIUnMuteConversationResponseModel : ${jsonEncode(afterAPIUnMuteConversationResponseModel)}");

      unMuteConversationLoader.value = false;

      if(context.mounted) {
        getConversationsDetailDataAPI(context: context,conversationId: conversationId,onItBy: false);
        update();
      }
    } else {
      unMuteConversationLoader.value = false;
      update();
    }
  }

  disappearingMessagesAPI({required BuildContext context, required String conversationId, required String duration}) async {

    disappearingMessagesLoader.value = true;
    update();

    disappearingMessagesResponseModel = await authenticationAPIRepository.disappearingMessagesCallRepo(
      context: context,
      conversationId: conversationId,
      muteConversationCallRequestModel: {"duration": duration},
    );

    if (disappearingMessagesResponseModel != null) {
      afterAPIDisappearingMessagesResponseModel.value = disappearingMessagesResponseModel!;

      log("afterAPIDisappearingMessagesResponseModel : ${jsonEncode(afterAPIDisappearingMessagesResponseModel)}");


      disappearingMessagesLoader.value = false;
      if(context.mounted) {
        getConversationsDetailDataAPI(context: context,conversationId: conversationId,onItBy: false);
        update();
      }
    } else {
      disappearingMessagesLoader.value = false;
      update();
    }
  }

  unBlockUserAPI({required BuildContext context, required String userId}) async {
    unBlockUserLoader.value = true;
    update();

    unBlockUserResponseModel = await authenticationAPIRepository.unBlockUserCallRepo(
      context: context,
      userId: userId,
    );

    if (unBlockUserResponseModel != null) {
      afterAPIUnBlockUserResponseModel.value = unBlockUserResponseModel!;
      log("✅ Unblock success: ${jsonEncode(afterAPIUnBlockUserResponseModel)}");


      block.value = false;
      if (getConversationsDetailDataResponseModel != null) {
        getConversationsDetailDataResponseModel!.isBlocked = false;
        getConversationsDetailDataResponseModel!.blockedByMe = false;
      }
      _chatHomeController?.markActionPerformed(ChatActionType.unblock);
      unBlockUserLoader.value = false;
      update();
    } else {
      unBlockUserLoader.value = false;
      update();
    }
  }

  unMatchConversationAPI({required BuildContext context, required String conversationId}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    unMatchLoader.value = true;
    update();

    unMatchResponseModel = await authenticationAPIRepository.unMatchConversationCallRepo(
      context: context,
      conversationId: conversationId,
    );

    if (unMatchResponseModel != null) {
      afterAPIUnMatchResponseModel.value = unMatchResponseModel!;

      log("afterAPIUnMatchResponseModel : ${jsonEncode(afterAPIUnMatchResponseModel)}");

      if (afterAPIUnMatchResponseModel["success"] == true) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.unMatchedSuccess.tr,
            status: 0,
            title: AppConstants.successText.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }

        Get.offAllNamed(RoutesConstants.homeNavigationScreen, arguments: {"index": 3});
      }
      unMatchLoader.value = false;
      _chatHomeController?.markActionPerformed(ChatActionType.deleteChat);
      update();
    } else {
      unMatchLoader.value = false;
      update();
    }
  }

  addFavoritesConversationAPI({required BuildContext context, required String conversationId}) async {

    addFavoritesLoader.value = true;
    update();

    addFavoritesResponseModel = await authenticationAPIRepository.addFavoritesConversationCallRepo(context: context, conversationId: conversationId);

    if (addFavoritesResponseModel != null) {
      afterAPIAddFavoritesResponseModel.value = addFavoritesResponseModel!;

      log("afterAPIAddFavoritesResponseModel : ${jsonEncode(afterAPIAddFavoritesResponseModel)}");

      _chatHomeController?.markActionPerformed(ChatActionType.addFavorite);
      addFavoritesLoader.value = false;
      update();
    } else {
      addFavoritesLoader.value = false;
      update();
    }
  }

  callBlockUserAPI({
    required BuildContext context,
    required Map<String, dynamic> blockUserRequestModel,
  }) async {
    blockUserLoader.value = true;
    update();

    blockUserResponseModel = await authenticationAPIRepository.blockUserCallRepo(
      context: context,
      blockUserRequestModel: blockUserRequestModel,
    );

    if (blockUserResponseModel != null) {
      log("✅ Block success: ${blockUserRequestModel.toString()}");
      afterAPIBlockUserResponseModel.value = blockUserResponseModel!;


      block.value = true;
      if (getConversationsDetailDataResponseModel != null) {
        getConversationsDetailDataResponseModel!.isBlocked = true;
        getConversationsDetailDataResponseModel!.blockedByMe = true;
      }
      _chatHomeController?.markActionPerformed(ChatActionType.block);
      blockUserLoader.value = false;
      update();
    } else {
      blockUserLoader.value = false;
      update();
    }
  }

  removeFavoritesAPI({required BuildContext context, required String conversationId}) async {

    removeFavoritesLoader.value = true;
    update();

    removeFavoritesResponseModel = await authenticationAPIRepository.removeFavoritesConversationCallRepo(
      context: context,
      conversationId: conversationId,
    );

    if (removeFavoritesResponseModel != null) {
      afterAPIRemoveFavoritesResponseModel.value = removeFavoritesResponseModel!;

      log("afterAPIRemoveFavoritesResponseModel : ${jsonEncode(afterAPIRemoveFavoritesResponseModel)}");



      _chatHomeController?.markActionPerformed(ChatActionType.removeFavorite);
      removeFavoritesLoader.value = false;
      update();
    } else {
      removeFavoritesLoader.value = false;
      update();
    }
  }

  void showPermissionDialog({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onOpenSettings,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: customColors.brandColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: customColors.customTextFieldBorderColor ?? Colors.grey,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: customColors.customTextFieldBorderColor?.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_outline,
                  size: 32,
                  color: customColors.onBoardTitleColor,
                ),
              ),

              SizedBox(height: 16),


              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: customColors.onBoardTitleColor,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12),


              Text(
                message,
                style: TextStyle(
                  fontSize: 14,
                  color: customColors.onBoardDescColor,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 24),


              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: Text('Cancel'),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onOpenSettings,
                      child: Text('Open Settings'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

}
