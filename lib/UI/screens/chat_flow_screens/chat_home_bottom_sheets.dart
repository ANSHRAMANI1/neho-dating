import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_button.dart';
import 'package:neho_app/UI/screens/profile_inner_flow_screens_dir/profile_inner_common_widgets.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:neho_app/infrastructure/commons/constants/app_routes.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/common_widgets/neho_custom_glass_effect_button.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/infrastructure/models/responses/conversations_list_response_model.dart';
import 'chat_home_screen_controller.dart';
class ChatOptionsBottomSheet {
  static void show({
    required BuildContext context,
    required ChatHomeScreenController controller,
    required Conversation item,
    required int index,
  }) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    BaseGlassBottomSheet.show(
      context: context,
      height: 380,
      closeHide: true,
      child: Column(
        children: [
          NehoCustomButton(
            buttonText: item.isPinned!
                ? AppConstants.unpin.tr
                : AppConstants.pinChat.tr,
            secondary: true,
            onCustomButtonTap: () {
              controller.togglePinById(item.conversationId!,context);
              Get.back();
            },
          ),
          const SizedBox(height: 12),
          NehoCustomButton(
            buttonText: item.isFavorite!
                ? AppConstants.unfavoriteChat.tr
                : AppConstants.favoriteChat.tr,
            secondary: true,
            onCustomButtonTap: () {
              controller.toggleFavoriteById(item.conversationId!,context);
              Get.back();
            },
          ),
          const SizedBox(height: 12),
          NehoCustomButton(
            buttonText: item.isMuted!
                ? AppConstants.unmute.tr
                : AppConstants.mute.tr,
            secondary: true,
            onCustomButtonTap: () {
              Get.back();if(item.isMuted!){controller.toggleMuteById(item.conversationId!,context);}else{
              MuteOptionsBottomSheet.show(
                context: context,
                controller: controller,
                index: index,
                item: item,
              );}
            },
          ),
          const SizedBox(height: 12),
          NehoCustomButton(
            buttonText: (!item.isBlocked!)?AppConstants.block.tr:AppConstants.blocked.tr,
            secondary: true,
            onCustomButtonTap: () {
              Get.back();
             (!item.isBlocked!)?Get.toNamed(RoutesConstants.chatScreen, arguments: {"block": true,"conversationId":"${item.conversationId}","object":item}):();
            },
            titleColor: customColors.redColor,
          ),
          const SizedBox(height: 28),
          NehoCustomButton(
            buttonText: AppConstants.cancel.tr,
            isPrimary: true,
            onCustomButtonTap: () => Get.back(),
          ),
        ],
      ),
    );
  }
}



class MuteOptionsBottomSheet {
  static void show({
    required BuildContext context,
    required ChatHomeScreenController controller,
    required int index,
    required Conversation item,
  }) {
    BaseGlassBottomSheet.show(
      context: context,
      height: 370,
      title: AppConstants.mute.tr,
      subtitle: AppConstants.muteDes.tr,
      child: Column(
        children: [
          Obx(
                () => NehoSelectableList(
              options: controller.muteNotificationTimeList,
              selectedList: controller.muteNotificationTimeSelected.toList(),
              onSelect: controller.updateMuteNotificationTime,
            ),
          ).paddingSymmetric(vertical: 16),
          NehoCustomButton(
            buttonText: AppConstants.mute.tr,
            isPrimary: true,
            onCustomButtonTap: () {
              controller.toggleMuteById(item.conversationId!,context);
              controller.muteNotificationTimeSelected.clear();
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}


class BaseGlassBottomSheet {
  static Future<void> show({
    required BuildContext context,
    required Widget child,
    double? height,
    bool closeHide = false,
    String? title,
    String? subtitle,
  }) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (navigatorContext) {
        final customColors = Theme.of(context).extension<MyCustomColors>()!;

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: GlassContainer(
            height: height,
            width: MediaQuery.of(context).size.width,
            gradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.6),
                Colors.white.withValues(alpha: 0.4),
                Colors.white.withValues(alpha: 0.2),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderGradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.4),
                Colors.white.withValues(alpha: 0.2),
                Colors.transparent,
                Colors.white.withValues(alpha: 0.4),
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
                _buildHandle(customColors),
                if (!closeHide) _buildHeader(navigatorContext, customColors, title, subtitle),
                if (closeHide) const SizedBox(height: 16),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _buildHandle(MyCustomColors customColors) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 2),
      child: Container(
        width: 40,
        height: 6,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
          color: customColors.toggleColor?.withValues(alpha: 0.6),
        ),
      ),
    );
  }

  static Widget _buildHeader(
      BuildContext navigatorContext,
      MyCustomColors customColors,
      String? title,
      String? subtitle,
      ) {
    return Container(
      height: 64,
      padding: const EdgeInsets.only(right: 16, left: 16, top: 4),
      child: Row(
        mainAxisAlignment: title != null
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.end,
        children: [
          if (title != null || subtitle != null)
            SizedBox(
              height: subtitle != null ? null : 50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  if (title != null)
                    CustomBaseTextWidget(
                      title: title,
                      titleColor: customColors.onBoardTitleColor,
                      fontFamily: FontConstant.archivoMedium,
                      fontSize: 20,
                    ),
                  if (subtitle != null)
                    CustomBaseTextWidget(
                      title: subtitle,
                      titleColor: customColors.onBoardTitleColor,
                      fontFamily: FontConstant.archivoMedium,
                      fontSize: 14,
                    ).paddingSymmetric(vertical: 5),
                ],
              ),
            ),
          NehoCustomGlassEffectButton2(
            onTap: () => Navigator.pop(navigatorContext),
            imagePath: ImageConstants.closeIcon,
          ),
        ],
      ),
    );
  }
}