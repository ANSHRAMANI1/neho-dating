import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import "package:neho_app/infrastructure/models/call_models.dart";
import 'dart:developer';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'call_controller.dart';

class VideoOutgoingCallScreen extends StatelessWidget {
  const VideoOutgoingCallScreen({super.key});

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
        backgroundColor: Colors.black,
        body: Obx(() {
          final status = controller.callStatus.value;
          final name = controller.remoteName.value;
          final image = controller.remoteImage.value;
          final remoteUid = controller.remoteUid.value;
          final localUid = controller.localUid.value;
          (controller.formattedDuration == "00:00") ? {} : FlutterRingtonePlayer().stop();

          log("🎥 Video Screen State:");
          log("   - Status: ${status.name}");
          log("   - Remote UID: $remoteUid");
          log("   - Local UID: $localUid");

          return Stack(
            children: [
              // Remote video or placeholder
              if (status == CallStatus.connected && remoteUid != 0)
                Positioned.fill(
                  child: Container(
                    color: Colors.black,
                    child: AgoraVideoView(
                      controller: VideoViewController.remote(
                        rtcEngine: controller.engine!,
                        canvas: VideoCanvas(
                          uid: remoteUid,
                          renderMode: RenderModeType.renderModeHidden,
                        ),
                        connection: RtcConnection(
                          channelId: controller.currentChannelName ?? '',
                        ),
                      ),
                    ),
                  ),
                )
              else
                Positioned.fill(
                  child: Container(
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
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 160,
                            height: 160,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: getStatusColor(status, customColors).withValues(alpha: 0.3),
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: getStatusColor(status, customColors).withValues(alpha: 0.2),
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
                                      errorBuilder: (_, __, ___) => buildDefaultAvatar(customColors),
                                    )
                                  : buildDefaultAvatar(customColors),
                            ),
                          ),
                          SizedBox(height: 24),
                          Text(
                            name,
                            style: TextStyle(
                              color: customColors.onBoardTitleColor,
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                              fontFamily: FontConstant.archivoSemiBold,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            getStatusText(status, controller),
                            style: TextStyle(
                              color: getStatusColor(status, customColors),
                              fontSize: 16,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                          ),
                          if (status == CallStatus.connecting || status == CallStatus.ringing)
                            Padding(
                              padding: EdgeInsets.only(top: 20),
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  customColors.purpuleColor ?? Colors.purple,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),

              // Local video preview (PIP)
              if (status == CallStatus.connected)
                Positioned(
                  top: 60,
                  right: 16,
                  child: GestureDetector(
                    onTap: () {
                      log("📹 Local video tapped");
                    },
                    child: Container(
                      width: 120,
                      height: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 2,
                        ),
                        color: Colors.grey[900],
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.5),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: controller.isVideoMuted.value
                            ? Container(
                                color: customColors.customTextFieldFilledColor,
                                child: Center(
                                  child: Icon(
                                    Icons.videocam_off,
                                    color: customColors.onBoardDescColor,
                                    size: 40,
                                  ),
                                ),
                              )
                            : AgoraVideoView(
                                controller: VideoViewController(
                                  rtcEngine: controller.engine!,
                                  canvas: VideoCanvas(
                                    uid: 0,
                                    renderMode: RenderModeType.renderModeHidden,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ),
                ),

              // Top bar with user info
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.7),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                fontFamily: FontConstant.archivoSemiBold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              status == CallStatus.connected
                                  ? controller.formattedDuration
                                  : getStatusText(status, controller),
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                fontFamily: FontConstant.archivoRegular,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: getStatusColor(status, customColors).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: getStatusColor(status, customColors).withValues(alpha: 0.4),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.videocam,
                                color: getStatusColor(status, customColors),
                                size: 16,
                              ),
                              SizedBox(width: 6),
                              Text(
                                AppConstants.video.tr,
                                style: TextStyle(
                                  color: getStatusColor(status, customColors),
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
                  ),
                ),
              ),

              // Bottom controls
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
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
                                icon: controller.isVideoMuted.value ? Icons.videocam_off : Icons.videocam,
                                label: AppConstants.camera.tr,
                                onTap: controller.toggleVideo,
                                isActive: controller.isVideoMuted.value,
                                customColors: customColors,
                              ),
                              buildGlassControlButton(
                                icon: Icons.flip_camera_ios,
                                label: AppConstants.flip.tr,
                                onTap: controller.switchCamera,
                                isActive: false,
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
                                  color: (customColors.redColor ?? Colors.red).withValues(alpha: 0.5),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.call_end,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget buildDefaultAvatar(MyCustomColors customColors) {
    return Container(
      color: customColors.customTextFieldFilledColor,
      child: Icon(
        Icons.person,
        size: 80,
        color: customColors.onBoardDescColor,
      ),
    );
  }

  String getStatusText(CallStatus status, CallController controller) {
    switch (status) {
      case CallStatus.idle:
        return AppConstants.initializing.tr;
      case CallStatus.ringing:
        return AppConstants.ringing.tr;
      case CallStatus.connecting:
      case CallStatus.initiating:
        return AppConstants.connecting.tr;
      case CallStatus.connected:
        return (controller.formattedDuration == "00:00") ? AppConstants.connecting.tr : AppConstants.connected.tr;
      case CallStatus.ended:
      case CallStatus.failed:
      case CallStatus.rejected:
      case CallStatus.missed:
      case CallStatus.busy:
      case CallStatus.cancelled:
        return AppConstants.callEnd.tr;
    }
  }

  Color getStatusColor(CallStatus status, MyCustomColors customColors) {
    switch (status) {
      case CallStatus.ringing:
        return customColors.warningColor ?? Colors.orange;
      case CallStatus.connecting:
        return customColors.blueColor ?? Colors.blue;
      case CallStatus.connected:
        return customColors.successColor ?? Colors.green;
      case CallStatus.ended:
      case CallStatus.failed:
      case CallStatus.rejected:
      case CallStatus.missed:
      case CallStatus.busy:
      case CallStatus.cancelled:
        return customColors.redColor ?? Colors.red;
      default:
        return customColors.onBoardDescColor ?? Colors.white70;
    }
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
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: isActive
                      ? (customColors.purpuleColor ?? Colors.purple).withValues(alpha: 0.3)
                      : Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isActive
                        ? (customColors.purpuleColor ?? Colors.purple).withValues(alpha: 0.5)
                        : Colors.white.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: isActive ? (customColors.purpuleColor ?? Colors.purple) : Colors.white,
                  size: 26,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
            fontFamily: FontConstant.archivoRegular,
          ),
        ),
      ],
    );
  }
}
