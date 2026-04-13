import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import '../../../infrastructure/commons/constants/app_constants.dart';
import '../../../infrastructure/commons/constants/font_constant.dart';
import '../../common_widgets/common_inkwell_button.dart';
import 'notification_setting_screen_controller.dart';

class NotificationSettingScreen extends GetView<NotificationSettingScreenController> {
  const NotificationSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationSettingScreenController>(
      init: Get.find<NotificationSettingScreenController>(),
      builder: (NotificationSettingScreenController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Material(
          color: customColors.brandColor,
          child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light ? ImageConstants.noiseBgLight : ImageConstants.noiseBgDark),
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.brandColor,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: MediaQuery.of(context).padding.top),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 72,
                    // padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        NehoCustomGlassEffectButton(
                          onTap: () {
                            Get.back();
                          },
                          imagePath: ImageConstants.backIcon,
                        ),
                        SizedBox(width: 12),
                        CustomBaseTextWidget(
                          title: AppConstants.notification.tr,
                          titleColor: customColors.onBoardTitleColor,
                          fontFamily: FontConstant.archivoMedium,
                          fontSize: 24,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  NehoSettingTitle(title: AppConstants.notificationMessageTitle.tr).paddingOnly(bottom: 8),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationMessageNewMessages.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationMessageNewMessages.tr,
                          subtitle: AppConstants.notificationMessageNewMessagesSubtitle.tr,
                          pushNotification: controller.messageMassagesPush,
                          inAppNotification: controller.messageMassagesApp,id: controller.messageMassagesId
                      );
                    },
                  ),

                  NehoSettingSubTitle(subtitle: AppConstants.notificationMessageDescription.tr),
                  SizedBox(height: 24),
                  NehoSettingTitle(title: AppConstants.notificationMatchTitle.tr).paddingOnly(bottom: 8),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationMatchNewAdmires.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationMatchNewAdmires.tr,
                          subtitle: AppConstants.notificationMatchNewAdmiresSubtitle.tr,
                          pushNotification: controller.matchAdmiresPush,
                          inAppNotification: controller.matchAdmiresApp,id: controller.matchAdmiresId
                      );
                    },
                  ),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationMatchNewMatches.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationMatchNewMatches.tr,
                          subtitle: AppConstants.notificationMatchNewMatchesSubtitle.tr,
                          pushNotification: controller.matchNewMatchesPush,
                          inAppNotification: controller.matchNewMatchesApp,id: controller.matchNewMatchesId
                      );
                    },
                  ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationMatchExpiringMatches.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationMatchExpiringMatches.tr,
                  //       subtitle: AppConstants.notificationMatchExpiringMatchesSubtitle.tr,
                  //       pushNotification: controller.matchExpiringPush,
                  //       inAppNotification: controller.matchExpiringApp,id: controller.matchExpiringId
                  //     );
                  //   },
                  // ),
                  NehoSettingSubTitle(subtitle: AppConstants.notificationMatchDescription.tr),
                  SizedBox(height: 24),
                  NehoSettingTitle(title: AppConstants.notificationProfileTitle.tr).paddingOnly(bottom: 8),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationProfileTips.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationProfileTips.tr,
                          subtitle: AppConstants.notificationProfileTipsSubtitle.tr,
                          pushNotification: controller.profileTipsPush,
                          inAppNotification: controller.profileTipsApp,id: controller.profileTipsId
                      );
                    },
                  ),
                  NehoSettingSubTitle(subtitle: AppConstants.notificationProfileDescription.tr),
                  SizedBox(height: 24),
                  NehoSettingTitle(title: AppConstants.notificationRewardTitle.tr).paddingOnly(bottom: 8),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationRewardDailyReminders.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationRewardDailyReminders.tr,
                          subtitle: AppConstants.notificationRewardDDailyRemindersSubtitle.tr,
                          pushNotification: controller.rewardDailyPush,
                          inAppNotification: controller.rewardDailyApp,id: controller.rewardDailyId
                      );
                    },
                  ),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationRewardBonusDrops.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationRewardBonusDrops.tr,
                          subtitle: AppConstants.notificationRewardBonusDropsSubtitle.tr,
                          pushNotification: controller.rewardBonusPush,
                          inAppNotification: controller.rewardBonusApp,id: controller.rewardBonusId
                      );
                    },
                  ),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationRewardMilestoneRewards.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationRewardMilestoneRewards.tr,
                          subtitle: AppConstants.notificationRewardMilestoneRewardsSubtitle.tr,
                          pushNotification: controller.rewardMilestonePush,
                          inAppNotification: controller.rewardMilestoneApp,id: controller.rewardMilestoneId
                      );
                    },
                  ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationRewardFreeBoosts.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationRewardFreeBoosts.tr,
                  //       subtitle: AppConstants.notificationRewardFreeBoostsSubtitle.tr,
                  //       pushNotification: controller.rewardFreeBoostsPush,
                  //       inAppNotification: controller.rewardFreeBoostsApp,id: controller.rewardFreeBoostsId
                  //     );
                  //   },
                  // ),
                  NehoSettingSubTitle(subtitle: AppConstants.notificationRewardDescription.tr),
                  SizedBox(height: 24),
                  NehoSettingTitle(title: AppConstants.notificationPaymentTitle.tr).paddingOnly(bottom: 8),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationPaymentPurchaseConfirmations.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationPaymentPurchaseConfirmations.tr,
                          subtitle: AppConstants.notificationPaymentPurchaseConfirmationsSubtitle.tr,
                          pushNotification: controller.paymentPurchasePush,
                          inAppNotification: controller.paymentPurchaseApp,id: controller.paymentPurchaseId
                      );
                    },
                  ),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationPaymentSubscriptionActivation.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationPaymentSubscriptionActivation.tr,
                          subtitle: AppConstants.notificationPaymentSubscriptionActivationSubtitle.tr,
                          pushNotification: controller.paymentSubscriptionActivationPush,
                          inAppNotification: controller.paymentSubscriptionActivationApp,id: controller.paymentSubscriptionActivationId
                      );
                    },
                  ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationPaymentSubscriptionRenewalReminders.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationPaymentSubscriptionRenewalReminders.tr,
                  //       subtitle: AppConstants.notificationPaymentSubscriptionRenewalRemindersSubtitle.tr,
                  //       pushNotification: controller.paymentSubscriptionRenewalPush,
                  //       inAppNotification: controller.paymentSubscriptionRenewalApp,id: controller.paymentSubscriptionRenewalId
                  //     );
                  //   },
                  // ),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationPaymentRenewalStatus.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationPaymentRenewalStatus.tr,
                          subtitle: AppConstants.notificationPaymentRenewalStatusSubtitle.tr,
                          pushNotification: controller.paymentSuccessPush,
                          inAppNotification: controller.paymentSuccessApp,id: controller.paymentSuccessId
                      );
                    },
                  ),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationPaymentMethodIssues.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationPaymentMethodIssues.tr,
                          subtitle: AppConstants.notificationPaymentMethodIssuesSubtitle.tr,
                          pushNotification: controller.paymentPaymentPush,
                          inAppNotification: controller.paymentPaymentApp,id: controller.paymentPaymentId
                      );
                    },
                  ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationPaymentInvoiceEmails.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationPaymentInvoiceEmails.tr,
                  //       subtitle: AppConstants.notificationPaymentInvoiceEmailsSubtitle.tr,
                  //       pushNotification: controller.paymentInvoicePush,
                  //       inAppNotification: controller.paymentInvoiceApp,id: controller.paymentInvoiceId
                  //     );
                  //   },
                  // ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationPaymentOfferAlerts.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationPaymentOfferAlerts.tr,
                  //       subtitle: AppConstants.notificationPaymentOfferAlertsSubtitle.tr,
                  //       pushNotification: controller.paymentOfferPush,
                  //       inAppNotification: controller.paymentOfferApp,id: controller.paymentOfferId
                  //     );
                  //   },
                  // ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationPaymentRefundConfirmations.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationPaymentRefundConfirmations.tr,
                  //       subtitle: AppConstants.notificationPaymentRefundConfirmationsSubtitle.tr,
                  //       pushNotification: controller.paymentRefundConfirmationsPush,
                  //       inAppNotification: controller.paymentRefundConfirmationsApp,id: controller.paymentRefundConfirmationsId
                  //     );
                  //   },
                  // ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationPaymentPriceChangeNotices.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationPaymentPriceChangeNotices.tr,
                  //       subtitle: AppConstants.notificationPaymentPriceChangeNoticesSubtitle.tr,
                  //       pushNotification: controller.paymentPriceChangePush,
                  //       inAppNotification: controller.paymentPriceChangeApp,id: controller.paymentPriceChangeId
                  //     );
                  //   },
                  // ),
                  NehoSettingSubTitle(subtitle: AppConstants.notificationPaymentDescription.tr),
                  SizedBox(height: 24),
                  NehoSettingTitle(title: AppConstants.notificationOtherTitle.tr).paddingOnly(bottom: 8),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationOtherAppUpdates.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationOtherAppUpdates.tr,
                  //       subtitle: AppConstants.notificationOtherAppUpdatesSubtitle.tr,
                  //       pushNotification: controller.otherUpdatesPush,
                  //       inAppNotification: controller.otherUpdatesApp,id: controller.otherUpdatesId
                  //     );
                  //   },
                  // ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationOtherFeatureAnnouncements.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationOtherFeatureAnnouncements.tr,
                  //       subtitle: AppConstants.notificationOtherFeatureAnnouncementsSubtitle.tr,
                  //       pushNotification: controller.otherFeaturePush,
                  //       inAppNotification: controller.otherFeatureApp,id: controller.otherFeatureId
                  //     );
                  //   },
                  // ),
                  // NehoSettingOptionTile(
                  //   title: AppConstants.notificationOtherSafetyAlerts.tr,
                  //   onTap: () {
                  //     controller.showNotificationSettingsBottomSheet(
                  //       context: context,
                  //       title: AppConstants.notificationOtherSafetyAlerts.tr,
                  //       subtitle: AppConstants.notificationOtherSafetyAlertsSubtitle.tr,
                  //       pushNotification: controller.otherSafetyAlertsPush,
                  //       inAppNotification: controller.otherSafetyAlertsApp,id: controller.otherSafetyAlertsId
                  //     );
                  //   },
                  // ),
                  NehoSettingOptionTile(
                    title: AppConstants.notificationOtherLoginAlerts.tr,
                    onTap: () {
                      controller.showNotificationSettingsBottomSheet(
                          context: context,
                          title: AppConstants.notificationOtherLoginAlerts.tr,
                          subtitle: AppConstants.notificationOtherLoginAlertsSubtitle.tr,
                          pushNotification: controller.otherLoginAlertsPush,
                          inAppNotification: controller.otherLoginAlertsApp,id: controller.otherLoginAlertsId
                      );
                    },
                  ),
                  NehoSettingSubTitle(subtitle: AppConstants.notificationOtherDescription.tr),
                  SizedBox(height: 60),
                ],
              ).paddingSymmetric(horizontal: 16),
            ),
          ),
        );
      },
    );
  }
}

class NehoSettingOptionTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const NehoSettingOptionTile({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return CustomInkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        height: 56,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
            side: BorderSide(color: customColors.customTextFieldBorderColor!),
          ),
          color: customColors.selectionInActiveColor!,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              /// LEFT → TITLE
              Expanded(
                child: CustomBaseTextWidget(
                  title: title,
                  titleColor: customColors.onBoardTitleColor,
                  fontSize: 16,
                  fontFamily: FontConstant.archivoRegular,
                ),
              ),

              /// RIGHT → ARROW ICON
              SvgPicture.asset(ImageConstants.nextIcon),
            ],
          ),
        ),
      ),
    );
  }
}

class NehoSettingTitle extends StatelessWidget {
  final String title;

  const NehoSettingTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return CustomBaseTextWidget(title: title, titleColor: customColors.onBoardTitleColor, fontFamily: FontConstant.archivoSemiBold, fontSize: 20);
  }
}

class NehoSettingSubTitle extends StatelessWidget {
  final String subtitle;

  const NehoSettingSubTitle({super.key, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return CustomBaseTextWidget(title: subtitle, titleColor: customColors.onBoardDescColor, fontFamily: FontConstant.archivoRegular, fontSize: 12);
  }
}

class NehoSettingSwitchTile extends StatelessWidget {
  final String title;
  final bool push;
  final RxBool switchValue; // reactive value
  final RxBool otherSwitchValue; // reactive value
  final RxString? id; // reactive value
  final Color? activeColor;

  const NehoSettingSwitchTile({super.key, required this.title, required this.switchValue,required this.push, this.activeColor,required this.otherSwitchValue,this.id});

  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      height: 58,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
          side: BorderSide(width: 2, color: customColors.toggleColor!.withValues(alpha: 0.08)),
        ),
        // color: customColors.selectionInActiveColor!,
        color: customColors.toggleColor?.withValues(alpha: 0.6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            /// LEFT → TITLE
            Expanded(
              child: CustomBaseTextWidget(
                title: title,
                titleColor: customColors.onBoardTitleColor,
                fontSize: 16,
                fontFamily: FontConstant.archivoMedium,
              ),
            ),
            NehoAnimatedSettingSwitch(
              value: switchValue,
              activeColor: customColors.greenColor,id: id,otherSwitchValue: otherSwitchValue,push: push,
              inactiveColor: customColors.customTextFieldFilledColor,
              knobColor: customColors.toggleColor,
            ),

            /// RIGHT → SWITCH (replaces arrow icon)
          ],
        ),
      ),
    );
  }
}
class NehoAnimatedSettingSwitch extends StatelessWidget {
  final RxBool value;                // this switch's own value
  final RxBool otherSwitchValue;    // the opposite switch
  final bool push;

  final double width;
  final double height;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? knobColor;
  final RxString? id;



 NehoAnimatedSettingSwitch({
    super.key,
    required this.value,
    required this.push,
    required this.otherSwitchValue,
    this.id,
    this.width = 42,
    this.height = 24,
    this.activeColor,
    this.inactiveColor,
    this.knobColor,

  });
final controller=Get.find<NotificationSettingScreenController>();
  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return Obx(() {
      return GestureDetector(
        onTap: () {
          value.value = !value.value;       // ONLY toggle its own value!
          final req = controller.buildUpdateNotificationRequest(
            notificationId: id!.value,
            push: push ? value.value : otherSwitchValue.value,
            inApp: push ? otherSwitchValue.value : value.value,
          );

          controller.callUpdateNotificationAPI(
            context: Get.context!,
            updateNotificationRequestModel: req,
          );

          // Debug
          log("PUSH = ${push ? value.value : otherSwitchValue.value}");
          log("IN-APP = ${push ? otherSwitchValue.value : value.value}");
          log("ID = ${id?.value}");
        },

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: width,
          height: height,
          padding: const EdgeInsets.all(2),

          /// UI MUST depend ONLY on THIS switch's value
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: value.value
                ? (activeColor ?? customColors.greenColor!)
                : (inactiveColor ?? customColors.customTextFieldFilledColor!),
          ),

          child: AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment:
            value.value ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: height - 4,
              height: height - 4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: knobColor ?? customColors.toggleColor!,
              ),
            ),
          ),
        ),
      );
    });
  }
}
