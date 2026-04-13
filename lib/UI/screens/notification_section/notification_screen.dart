import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/notification_section/notification_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';

class NotificationScreen extends GetView<NotificationController> {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationController>(
      init: NotificationController(authenticationAPIRepository: Get.find()),
      builder: (NotificationController controller) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;
        return Scaffold(
          backgroundColor: customColors.brandColor,
          body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  (Theme.of(context).brightness == Brightness.light
                      ? ImageConstants.noiseBgLight
                      : ImageConstants.noiseBgDark),
                ),
                fit: BoxFit.cover,
              ),
              color: customColors.brandColor,
            ),
            child: Column(
              children: [
                Container(height: MediaQuery.of(context).padding.top),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 72,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        NehoCustomGlassEffectButton(
                          onTap: () {
                            Get.back();
                          },
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: CustomBaseTextWidget(
                            title: AppConstants.notificationText.tr,
                            fontSize: 24,
                            titleColor: customColors.onBoardTitleColor,
                            fontFamily: FontConstant.archivoMedium,
                          ),
                        ),
                        SizedBox(width: 12),
                        NehoCustomGlassEffectButton(
                          onTap: () {
                            Get.toNamed(RoutesConstants.notificationSettingScreen);
                          },
                          imagePath: ImageConstants.settingIcon,
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child:  (controller.getNotificationResponseModel?.notifications??[]).isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                ImageConstants.noNotificationsIcon,
                              ),
                              SizedBox(height: 8),
                              CustomBaseTextWidget(
                                title: AppConstants.noNotificationTitleText.tr,
                                fontSize: 24,
                                titleColor: customColors.onBoardTitleColor,
                                fontFamily: FontConstant.archivoSemiBold,
                              ),
                              SizedBox(height: 8),
                              CustomBaseTextWidget(
                                title: AppConstants.noNotificationDescText.tr,
                                fontSize: 16,
                                titleColor: customColors.onBoardDescColor,
                                fontFamily: FontConstant.archivoRegular,
                              ),
                            ],
                          ),
                        )
                      : controller.apiLoader.value
                      ? Center(child: CircularProgressIndicator())
                      : SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            children: List<Widget>.generate(
                              controller.getNotificationResponseModel?.notifications?.length??0,
                              // controller.notificationList.length,
                              (index) {
                                 var notificationData =
                                controller.getNotificationResponseModel!.notifications![index];
                                    // controller.notificationList[index];
                                DateTime currentDate = DateTime.parse(notificationData.createdAt.toString());
                                String currentLabel = controller.getDayLabel(currentDate);


                                bool showHeader = false;
                                if (index == 0) {
                                  showHeader = true;
                                } else {
                                  DateTime prevDate = DateTime.parse(controller.notificationList[index - 1].date.toString());
                                  if (controller.getDayLabel(prevDate) != currentLabel) {
                                    showHeader = true;
                                  }
                                }
                                return Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (showHeader)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 16, bottom: 8, left: 4),
                                        child: CustomBaseTextWidget(
                                          title: currentLabel,
                                          fontSize: 14,
                                          titleColor: Colors.grey, // Aap customColors.onBoardDescColor bhi use kar sakte hain
                                          fontFamily: FontConstant.archivoMedium,
                                        ),
                                      ),
                                    Slidable(
                                      key: ValueKey(index),
                                      groupTag: 'chats',
                                      endActionPane: ActionPane(
                                        motion: ScrollMotion(),
                                        dragDismissible: false,
                                        extentRatio: 0.2,
                                        children: [
                                          CustomSlidableAction(
                                            onPressed: (context) {},
                                            backgroundColor: Colors.transparent,
                                            child: SvgPicture.asset(
                                              ImageConstants.deleteButtonIcon,
                                            ),
                                          ),
                                        ],
                                      ),
                                      child: Builder(
                                        builder: (context) {
                                          return AnimatedBuilder(
                                              animation: Slidable.of(context)!.animation,
                                              builder: (context, child) {
                                                final double ratio = Slidable.of(context)!.ratio;
                                                // ratio 0 se 1 ke beech hoti hai. 0 matlab band, 1 matlab pura khula.
                                                bool isVisible = ratio.abs() > 0.1;
                                              return Container(
                                                width: double.infinity,
                                                padding: const EdgeInsets.all(16),
                                                margin: const EdgeInsets.symmetric(
                                                  vertical: 4,
                                                ),
                                                decoration: ShapeDecoration(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadiusGeometry.all(
                                                      Radius.circular(16),
                                                    ),
                                                  ),
                                                  color:
                                                      notificationData.isRead != null &&
                                                          (notificationData.isRead!)
                                                      ? isVisible?customColors
                                                          .customTextFieldActiveFilledColor:Colors.transparent
                                                      : customColors
                                                            .customTextFieldActiveFilledColor,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      width: 44,
                                                      height: 44,
                                                      padding: const EdgeInsets.all(8.0),
                                                      decoration: ShapeDecoration(
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadiusGeometry.all(
                                                                Radius.circular(12),
                                                              ),
                                                        ),
                                                        color:
                                                            customColors.onBoardTitleColor,
                                                      ),
                                                    ),
                                                    SizedBox(width: 12),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment.start,
                                                        children: [
                                                          CustomBaseTextWidget(
                                                            title: notificationData.title,
                                                            titleColor: customColors
                                                                .onBoardTitleColor,
                                                            fontSize: 16,
                                                            fontFamily:
                                                                FontConstant.archivoMedium,
                                                          ),
                                                          CustomBaseTextWidget(
                                                            title: notificationData.subtitle,
                                                            titleColor: customColors
                                                                .onBoardDescColor,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                FontConstant.archivoRegular,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 12),
                                                    Visibility(
                                                      visible:
                                                          !(notificationData.isRead != null &&
                                                              (notificationData.isRead!)),
                                                      child: Container(
                                                        width: 12,
                                                        height: 12,
                                                        decoration: BoxDecoration(
                                                          color: customColors.errorColor,
                                                          shape: BoxShape.circle,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }
                                          );
                                        }
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
