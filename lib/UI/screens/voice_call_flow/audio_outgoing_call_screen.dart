import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import "package:neho_app/infrastructure/models/call_models.dart";
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'call_controller.dart';

class AudioOutgoingCallScreen extends StatelessWidget {
  const AudioOutgoingCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CallController controller = Get.find<CallController>();
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.endCall(reason: 'user_back_button');
        }
      },
      child: Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            color: customColors.brandColor,
            image: DecorationImage(
              image: AssetImage(
                Theme.of(context).brightness == Brightness.light
                    ? ImageConstants.noiseBgLight
                    : ImageConstants.noiseBgDark,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Obx(() {
            final status = controller.callStatus.value;
            final name = controller.remoteName.value;
            final image = controller.remoteImage.value;

            return SafeArea(
              child: Column(
                children: [
                  buildTopSection(context, controller, status, name, customColors),
                  Spacer(),
                  buildMiddleContent(context, controller, status, name, image, customColors),
                  Spacer(),
                  buildBottomControls(context, controller, status, customColors),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget buildTopSection(
    BuildContext context,
    CallController controller,
    CallStatus status,
    String name,
    MyCustomColors customColors,
  ) {
    String statusText;
    Color statusColor;

    switch (status) {
      case CallStatus.idle:
        statusText = AppConstants.initializing.tr;
        statusColor = customColors.onBoardDescColor ?? Colors.white70;
        break;
      case CallStatus.ringing:
        statusText = AppConstants.calling.tr;
        statusColor = customColors.onBoardDescColor ?? Colors.white70;
        break;
      case CallStatus.connecting:
      case CallStatus.initiating:
        statusText = AppConstants.connecting.tr;
        statusColor = customColors.warningColor ?? Colors.orange;
        break;
      case CallStatus.connected:
        statusText = controller.formattedDuration;
        statusColor = customColors.successColor ?? Colors.green;
        break;
      case CallStatus.ended:
      case CallStatus.failed:
      case CallStatus.rejected:
      case CallStatus.missed:
      case CallStatus.busy:
      case CallStatus.cancelled:
        statusText = AppConstants.callEnd.tr;
        statusColor = customColors.redColor ?? Colors.red;
        break;
    }

    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    color: customColors.onBoardTitleColor,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    fontFamily: FontConstant.archivoSemiBold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha:0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: statusColor.withValues(alpha:0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      AppConstants.audio.tr,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        fontFamily: FontConstant.archivoSemiBold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              statusText,
              style: TextStyle(
                color: statusColor,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                fontFamily: FontConstant.archivoMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMiddleContent(
    BuildContext context,
    CallController controller,
    CallStatus status,
    String name,
    String image,
    MyCustomColors customColors,
  ) {
    if (status == CallStatus.ringing || status == CallStatus.connecting) {
      return buildRingingUI(name, image, status, customColors);
    }
    (controller.formattedDuration == "00:00") ? {} : FlutterRingtonePlayer().stop();
    if (status == CallStatus.connected) {
      return buildConnectedUI(name, image, controller, customColors);
    }

    return buildRingingUI(name, image, status, customColors);
  }

  Widget buildRingingUI(
    String name,
    String image,
    CallStatus status,
    MyCustomColors customColors,
  ) {
    final statusColor = status == CallStatus.ringing
        ? (customColors.warningColor ?? Colors.orange)
        : (customColors.purpuleColor ?? Colors.purple);

    return Column(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.8, end: 1.0),
          duration: Duration(milliseconds: 800),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: statusColor.withValues(alpha:0.3),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: statusColor.withValues(alpha:0.2),
                      blurRadius: 40,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: image.isNotEmpty
                      ? Image.network(
                          image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: customColors.customTextFieldFilledColor,
                            child: Icon(
                              Icons.person,
                              size: 80,
                              color: customColors.onBoardDescColor,
                            ),
                          ),
                        )
                      : Container(
                          color: customColors.customTextFieldFilledColor,
                          child: Icon(
                            Icons.person,
                            size: 80,
                            color: customColors.onBoardDescColor,
                          ),
                        ),
                ),
              ),
            );
          },
        ),
        SizedBox(height: 32),
        Text(
          name,
          style: TextStyle(
            color: customColors.onBoardTitleColor,
            fontSize: 32,
            fontWeight: FontWeight.w700,
            fontFamily: FontConstant.archivoBold,
            letterSpacing: 0.5,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            return TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 300 + (index * 200)),
              curve: Curves.easeInOut,
              builder: (context, value, child) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha:value),
                    shape: BoxShape.circle,
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  Widget buildConnectedUI(
    String name,
    String image,
    CallController controller,
    MyCustomColors customColors,
  ) {
    return Column(
      children: [
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: (customColors.successColor ?? Colors.green).withValues(alpha:0.3),
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: (customColors.successColor ?? Colors.green).withValues(alpha:0.2),
                blurRadius: 40,
                spreadRadius: 10,
              ),
            ],
          ),
          child: ClipOval(
            child: image.isNotEmpty
                ? Image.network(
                    image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: customColors.customTextFieldFilledColor,
                      child: Icon(
                        Icons.person,
                        size: 80,
                        color: customColors.onBoardDescColor,
                      ),
                    ),
                  )
                : Container(
                    color: customColors.customTextFieldFilledColor,
                    child: Icon(
                      Icons.person,
                      size: 80,
                      color: customColors.onBoardDescColor,
                    ),
                  ),
          ),
        ),
        SizedBox(height: 32),
        Text(
          name,
          style: TextStyle(
            color: customColors.onBoardTitleColor,
            fontSize: 32,
            fontWeight: FontWeight.w700,
            fontFamily: FontConstant.archivoBold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          (controller.formattedDuration == "00:00") ? 'Connecting' : 'Connected',
          style: TextStyle(
            color: customColors.successColor ?? Colors.green,
            fontSize: 16,
            fontFamily: FontConstant.archivoMedium,
          ),
        ),
      ],
    );
  }

  Widget buildBottomControls(
    BuildContext context,
    CallController controller,
    CallStatus status,
    MyCustomColors customColors,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      child: Column(
        children: [
          if (status == CallStatus.connected)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildGlassControlButton(
                  icon: controller.isAudioMuted.value ? Icons.mic_off : Icons.mic,
                  label: AppConstants.muteCall.tr,
                  onTap: controller.toggleMute,
                  isActive: controller.isAudioMuted.value,
                  customColors: customColors,
                ),
                buildGlassControlButton(
                  icon: controller.isSpeakerOn.value ? Icons.volume_up : Icons.volume_down,
                  label: AppConstants.speaker.tr,
                  onTap: controller.toggleSpeaker,
                  isActive: controller.isSpeakerOn.value,
                  customColors: customColors,
                ),
              ],
            ),
          if (status == CallStatus.connected) SizedBox(height: 24),
          GestureDetector(
            onTap: () => controller.endCall(reason: 'user_ended'),
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: customColors.redColor ?? Colors.red,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: (customColors.redColor ?? Colors.red).withValues(alpha:0.4),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Icon(Icons.call_end, color: Colors.white, size: 32),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildGlassControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required MyCustomColors customColors,
    bool isActive = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: isActive
                      ? (customColors.purpuleColor ?? Colors.purple).withValues(alpha:0.3)
                      : Colors.white.withValues(alpha:0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isActive
                        ? (customColors.purpuleColor ?? Colors.purple).withValues(alpha:0.5)
                        : Colors.white.withValues(alpha:0.2),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:0.1),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: isActive
                      ? (customColors.purpuleColor ?? Colors.purple)
                      : customColors.onBoardTitleColor,
                  size: 28,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: customColors.onBoardDescColor,
            fontSize: 12,
            fontFamily: FontConstant.archivoRegular,
          ),
        ),
      ],
    );
  }
}
