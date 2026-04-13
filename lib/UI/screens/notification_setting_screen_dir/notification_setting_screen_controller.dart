import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:glass_kit/glass_kit.dart';
import '../../../infrastructure/commons/constants/app_constants.dart';
import '../../../infrastructure/commons/constants/font_constant.dart';
import '../../../infrastructure/commons/constants/image_constants.dart';
import '../../../infrastructure/data_access_layer/networks/service/APIRepository/user_authentication_api_repository.dart';
import '../../../infrastructure/models/responses/notification_setting_data_response_model.dart';
import '../../common_widgets/neho_app_theme.dart';
import '../../common_widgets/neho_custom_glass_effect_button.dart';
import '../../commons/text_widgets/base/custom_base_text_widget.dart';
import 'notification_setting_screen.dart';

class NotificationSettingScreenController extends GetxController {
  IUserAuthenticationAPIRepository authenticationAPIRepository;

  NotificationSettingScreenController({required this.authenticationAPIRepository});
  RxBool notificationLoader = false.obs;

  // Message Notification
  RxBool messageMassagesPush = false.obs;
  RxString messageMassagesId = "".obs;
  RxBool messageMassagesApp = false.obs;


  //Match Notification
  RxBool matchAdmiresPush = false.obs;
  RxString matchAdmiresId = "".obs;
  RxBool matchAdmiresApp = false.obs;

  RxBool matchNewMatchesPush = false.obs;
  RxString matchNewMatchesId = "".obs;
  RxBool matchNewMatchesApp = false.obs;

  RxBool matchExpiringPush = false.obs;
  RxString matchExpiringId = "".obs;
  RxBool matchExpiringApp = false.obs;



  // Profile Notification
  RxBool profileTipsPush = false.obs;
  RxString profileTipsId = "".obs;
  RxBool profileTipsApp = false.obs;




  // Reward Notification
  RxBool rewardDailyPush = false.obs;
  RxString rewardDailyId = "".obs;
  RxBool rewardDailyApp = false.obs;

  RxBool rewardBonusPush = false.obs;
  RxString rewardBonusId = "".obs;
  RxBool rewardBonusApp = false.obs;

  RxBool rewardMilestonePush = false.obs;
  RxString rewardMilestoneId = "".obs;
  RxBool rewardMilestoneApp = false.obs;

  RxBool rewardFreeBoostsPush = false.obs;
  RxString rewardFreeBoostsId = "".obs;
  RxBool rewardFreeBoostsApp = false.obs;




  // Payment Notification
  RxBool paymentPurchasePush = false.obs;
  RxString paymentPurchaseId = "".obs;
  RxBool paymentPurchaseApp = false.obs;

  RxBool paymentSubscriptionActivationPush = false.obs;
  RxString paymentSubscriptionActivationId = "".obs;
  RxBool paymentSubscriptionActivationApp = false.obs;

  RxBool paymentSubscriptionRenewalPush = false.obs;
  RxString paymentSubscriptionRenewalId = "".obs;
  RxBool paymentSubscriptionRenewalApp = false.obs;

  RxBool paymentSuccessPush = false.obs;
  RxString paymentSuccessId = "".obs;
  RxBool paymentSuccessApp = false.obs;

  RxBool paymentPaymentPush = false.obs;
  RxString paymentPaymentId = "".obs;
  RxBool paymentPaymentApp = false.obs;

  RxBool paymentInvoicePush = false.obs;
  RxString paymentInvoiceId = "".obs;
  RxBool paymentInvoiceApp = false.obs;

  RxBool paymentOfferPush = false.obs;
  RxString paymentOfferId = "".obs;
  RxBool paymentOfferApp = false.obs;

  RxBool paymentRefundConfirmationsPush = false.obs;
  RxString paymentRefundConfirmationsId = "".obs;
  RxBool paymentRefundConfirmationsApp = false.obs;

  RxBool paymentPriceChangePush = false.obs;
  RxString paymentPriceChangeId = "".obs;
  RxBool paymentPriceChangeApp = false.obs;




  // Other Notification
  RxBool otherUpdatesPush = false.obs;
  RxString otherUpdatesId = "".obs;
  RxBool otherUpdatesApp = false.obs;

  RxBool otherFeaturePush = false.obs;
  RxString otherFeatureId = "".obs;
  RxBool otherFeatureApp = false.obs;

  RxBool otherSafetyAlertsPush = false.obs;
  RxString otherSafetyAlertsId = "".obs;   // ✅ EXACTLY AS YOU WANT
  RxBool otherSafetyAlertsApp = false.obs;

  RxBool otherLoginAlertsPush = false.obs;
  RxString otherLoginAlertsId = "".obs;
  RxBool otherLoginAlertsApp = false.obs;



  bool isUserScrolling = false;

  @override
  void onInit() {
    getNotificationSettingAPI( context:Get.context!);
    update();
    super.onInit();
  }
  NotificationSettingDataResponseModel? getNotificationDataResponseModel;
  Rx<NotificationSettingDataResponseModel> afterAPIGetNotificationDataResponseModel = NotificationSettingDataResponseModel().obs;


  getNotificationSettingAPI({required BuildContext context}) async {
    notificationLoader.value = true;
    update();

    getNotificationDataResponseModel = await authenticationAPIRepository.getNotificationSettingRepo(context: context);
    if (getNotificationDataResponseModel != null) {
      afterAPIGetNotificationDataResponseModel.value = getNotificationDataResponseModel!;
      mapNotificationValuesToUI();
      notificationLoader.value = false;
      update();
    }
  }

  void mapNotificationValuesToUI() {
    final list = afterAPIGetNotificationDataResponseModel.value.notificationSettings ?? [];

    for (var item in list) {
      switch (item.name) {

      // -------------------- MESSAGE NOTIFICATIONS --------------------
        case "new_messages":
          messageMassagesPush.value = item.settings?.pushNotifications ?? false;
          messageMassagesApp.value = item.settings?.inAppNotifications ?? false;
          messageMassagesId.value = item.notificationId.toString();
          break;

      // -------------------- MATCH NOTIFICATIONS --------------------
        case "new_admires":
          matchAdmiresPush.value = item.settings?.pushNotifications ?? false;
          matchAdmiresApp.value = item.settings?.inAppNotifications ?? false;
          matchAdmiresId.value = item.notificationId.toString();
          break;

        case "new_matches":
          matchNewMatchesPush.value = item.settings?.pushNotifications ?? false;
          matchNewMatchesApp.value = item.settings?.inAppNotifications ?? false;
          matchNewMatchesId.value = item.notificationId.toString();
          break;

        case "expiring_matches":
          matchExpiringPush.value = item.settings?.pushNotifications ?? false;
          matchExpiringApp.value = item.settings?.inAppNotifications ?? false;
          matchExpiringId.value = item.notificationId.toString();
          break;

      // -------------------- PROFILE NOTIFICATIONS --------------------
        case "profile_tips":
          profileTipsPush.value = item.settings?.pushNotifications ?? false;
          profileTipsApp.value = item.settings?.inAppNotifications ?? false;
          profileTipsId.value = item.notificationId.toString();
          break;

      // -------------------- REWARD NOTIFICATIONS --------------------
        case "daily_reward_reminders":
          rewardDailyPush.value = item.settings?.pushNotifications ?? false;
          rewardDailyApp.value = item.settings?.inAppNotifications ?? false;
          rewardDailyId.value = item.notificationId.toString();
          break;

        case "bonus_reward_drops":
          rewardBonusPush.value = item.settings?.pushNotifications ?? false;
          rewardBonusApp.value = item.settings?.inAppNotifications ?? false;
          rewardBonusId.value = item.notificationId.toString();
          break;

        case "milestone_rewards":
          rewardMilestonePush.value = item.settings?.pushNotifications ?? false;
          rewardMilestoneApp.value = item.settings?.inAppNotifications ?? false;
          rewardMilestoneId.value = item.notificationId.toString();
          break;

        case "free_boosts_or_gifts":
          rewardFreeBoostsPush.value = item.settings?.pushNotifications ?? false;
          rewardFreeBoostsApp.value = item.settings?.inAppNotifications ?? false;
          rewardFreeBoostsId.value = item.notificationId.toString();
          break;

      // -------------------- PAYMENT NOTIFICATIONS --------------------
        case "purchase_confirmations":
          paymentPurchasePush.value = item.settings?.pushNotifications ?? false;
          paymentPurchaseApp.value = item.settings?.inAppNotifications ?? false;
          paymentPurchaseId.value = item.notificationId.toString();
          break;

        case "subscription_activation":
          paymentSubscriptionActivationPush.value = item.settings?.pushNotifications ?? false;
          paymentSubscriptionActivationApp.value = item.settings?.inAppNotifications ?? false;
          paymentSubscriptionActivationId.value = item.notificationId.toString();
          break;

        case "subscription_renewal_reminders":
          paymentSubscriptionRenewalPush.value = item.settings?.pushNotifications ?? false;
          paymentSubscriptionRenewalApp.value = item.settings?.inAppNotifications ?? false;
          paymentSubscriptionRenewalId.value = item.notificationId.toString();
          break;

        case "renewal_success_failed_renewal":
          paymentSuccessPush.value = item.settings?.pushNotifications ?? false;
          paymentSuccessApp.value = item.settings?.inAppNotifications ?? false;
          paymentSuccessId.value = item.notificationId.toString();
          break;

        case "payment_method_issues":
          paymentPaymentPush.value = item.settings?.pushNotifications ?? false;
          paymentPaymentApp.value = item.settings?.inAppNotifications ?? false;
          paymentPaymentId.value = item.notificationId.toString();
          break;

        case "invoice_or_receipt_emails":
          paymentInvoicePush.value = item.settings?.pushNotifications ?? false;
          paymentInvoiceApp.value = item.settings?.inAppNotifications ?? false;
          paymentInvoiceId.value = item.notificationId.toString();
          break;

        case "offer_alerts":
          paymentOfferPush.value = item.settings?.pushNotifications ?? false;
          paymentOfferApp.value = item.settings?.inAppNotifications ?? false;
          paymentOfferId.value = item.notificationId.toString();
          break;

        case "refund_confirmations":
          paymentRefundConfirmationsPush.value = item.settings?.pushNotifications ?? false;
          paymentRefundConfirmationsApp.value = item.settings?.inAppNotifications ?? false;
          paymentRefundConfirmationsId.value = item.notificationId.toString();
          break;

        case "price_change_notices":
          paymentPriceChangePush.value = item.settings?.pushNotifications ?? false;
          paymentPriceChangeApp.value = item.settings?.inAppNotifications ?? false;
          paymentPriceChangeId.value = item.notificationId.toString();
          break;

      // -------------------- OTHER NOTIFICATIONS --------------------
        case "app_updates":
          otherUpdatesPush.value = item.settings?.pushNotifications ?? false;
          otherUpdatesApp.value = item.settings?.inAppNotifications ?? false;
          otherUpdatesId.value = item.notificationId.toString();
          break;

        case "feature_announcements":
          otherFeaturePush.value = item.settings?.pushNotifications ?? false;
          otherFeatureApp.value = item.settings?.inAppNotifications ?? false;
          otherFeatureId.value = item.notificationId.toString();
          break;

        case "safety_alerts":
          otherSafetyAlertsPush.value = item.settings?.pushNotifications ?? false;
          otherSafetyAlertsApp.value = item.settings?.inAppNotifications ?? false;
          otherSafetyAlertsId.value = item.notificationId.toString();
          break;

        case "login_alerts":
          otherLoginAlertsPush.value = item.settings?.pushNotifications ?? false;
          otherLoginAlertsApp.value = item.settings?.inAppNotifications ?? false;
          otherLoginAlertsId.value = item.notificationId.toString();
          break;
      }
    }

    update();
  }

  RxBool updateNotificationLoader = false.obs;

  /// API Response Model
  Map<String, dynamic>? updateNotificationResponseModel;
  RxMap<String, dynamic> afterAPIUpdateNotificationResponseModel = <String, dynamic>{}.obs;


  callUpdateNotificationAPI({
    required BuildContext context,
    required Map<String, dynamic> updateNotificationRequestModel,
  }) async {
    updateNotificationLoader.value = true;
    update();

    updateNotificationResponseModel =
    await authenticationAPIRepository.updateNotificationCallRepo(
      context: context,
      updateNotificationRequestModel: updateNotificationRequestModel,
    );

    if (updateNotificationResponseModel != null) {
      log(updateNotificationRequestModel.toString());
      afterAPIUpdateNotificationResponseModel.value =
      updateNotificationResponseModel!;
      log(updateNotificationRequestModel.toString());
    }

    updateNotificationLoader.value = false;
    update();
  }

  Map<String, dynamic> buildUpdateNotificationRequest({
    required String notificationId,
    required bool push,
    required bool inApp,
  }) {
    return {
      "is_in_app_notification": inApp,
      "is_push_notification": push,
      "notification_id": notificationId
    };
  }

  Future<void> showNotificationSettingsBottomSheet({
    required BuildContext context,
    required String title,
    required String subtitle,
    required RxString id,
    required RxBool pushNotification,
    required RxBool inAppNotification,

  })
  async {
    await showModalBottomSheet(
      constraints: BoxConstraints(
        minHeight: 0,
        maxHeight: title.length>25?MediaQuery.of(context).size.height * 0.47:MediaQuery.of(context).size.height * 0.43,
      ),
      context: context,
      backgroundColor: Colors.transparent,
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return GlassContainer(
          width: MediaQuery.of(context).size.width,
          gradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.6),
              Colors.white.withValues(alpha: 0.4),
              Colors.white.withValues(alpha: 0.2)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderGradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.4),
              Colors.white.withValues(alpha: 0.2),
              Colors.transparent,
              Colors.white.withValues(alpha: 0.4)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: const [0.0, 0.5, 0.6, 1.0],
          ),
          blur: 10.0,
          borderWidth: 1,
          shadowColor: Colors.transparent,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          child: Column(
            children: [
              /// TOP DRAG HANDLE
              Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 2),
                child: Container(
                  width: 40,
                  height: 6,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                    color: customColors.toggleColor?.withValues(alpha: 0.6),
                  ),
                ),
              ),

              /// CLOSE BUTTON ROW
              Container(
                height: 64,
                padding: const EdgeInsets.only(right: 16, left: 16, top: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    NehoCustomGlassEffectButton2(
                      onTap: () => Navigator.pop(navigatorContext),
                      imagePath: ImageConstants.closeIcon,
                    ),
                  ],
                ),
              ),

              /// MAIN CONTENT
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// TITLE
                      CustomBaseTextWidget(maxLine: 2,
                        title: title,titleTextAlign: TextAlign.center,
                        titleColor: customColors.onBoardTitleColor,
                        fontFamily: FontConstant.archivoSemiBold,
                        fontSize: 24,
                      ),

                      /// SUBTITLE
                      CustomBaseTextWidget(maxLine: 2,
                          titleTextAlign: TextAlign.center,
                          title: subtitle,
                          titleColor: customColors.onBoardTitleColor,
                          fontFamily: FontConstant.archivoRegular,
                          fontSize: 16,
                        ).paddingSymmetric(horizontal: 25),


                      const SizedBox(height: 16),

                      /// PUSH NOTIFICATION SWITCH
                   NehoSettingSwitchTile(
                        title: AppConstants.pushNotifications.tr,push:true,
                        switchValue: pushNotification,otherSwitchValue: inAppNotification,id: id,
                      ),

                      /// IN-APP NOTIFICATION SWITCH
                      NehoSettingSwitchTile(
                        title: AppConstants.inAppNotifications.tr,push:false,
                        switchValue: inAppNotification,otherSwitchValue: pushNotification,id: id,
                     ),

                      const Spacer(),
                    ],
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
