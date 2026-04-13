import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'call_controller.dart';

class VideoIncomingCallScreen extends StatelessWidget {
  const VideoIncomingCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CallController controller = Get.find<CallController>();
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    final name = controller.remoteName.value;
    final image = controller.remoteImage.value;

    return PopScope(
      canPop: false,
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
          child: SafeArea(
            child: Column(
              children: [
                SizedBox(height: 60),
                Text(
                  AppConstants.incomingVideoCall.tr,
                  style: TextStyle(
                    color: customColors.onBoardDescColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: FontConstant.archivoMedium,
                  ),
                ),
                SizedBox(height: 40),
                // Animated avatar with pulsing effect
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.95, end: 1.05),
                  duration: Duration(milliseconds: 1000),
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
                            color: (customColors.successColor ?? Colors.green).withValues(alpha: 0.4),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: (customColors.successColor ?? Colors.green).withValues(alpha: 0.3),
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
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.videocam,
                      color: customColors.successColor ?? Colors.green,
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Text(
                      AppConstants.calling.tr,
                      style: TextStyle(
                        color: customColors.successColor ?? Colors.green,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: FontConstant.archivoMedium,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: (customColors.successColor ?? Colors.green).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: (customColors.successColor ?? Colors.green).withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.videocam,
                        color: customColors.successColor ?? Colors.green,
                        size: 18,
                      ),
                      SizedBox(width: 6),
                      Text(
                        AppConstants.video.tr,
                        style: TextStyle(
                          color: customColors.successColor ?? Colors.green,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          fontFamily: FontConstant.archivoSemiBold,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.only(bottom: 60),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildActionButton(
                        icon: Icons.call_end,
                        label: AppConstants.decline.tr,
                        color: customColors.redColor ?? Colors.red,
                        onTap: controller.rejectIncomingCall,
                        customColors: customColors,
                      ),
                      buildActionButton(
                        icon: Icons.videocam,
                        label: AppConstants.accept.tr,
                        color: customColors.successColor ?? Colors.green,
                        onTap:(){
                          controller.acceptIncomingCall(context);
                        },
                        customColors: customColors,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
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

  Widget buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    required MyCustomColors customColors,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.4),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 32),
          ),
        ),
        SizedBox(height: 12),
        Text(
          label,
          style: TextStyle(
            color: customColors.onBoardDescColor,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: FontConstant.archivoMedium,
          ),
        ),
      ],
    );
  }
}
