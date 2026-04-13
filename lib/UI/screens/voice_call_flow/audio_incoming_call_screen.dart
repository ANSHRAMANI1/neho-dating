import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';
import 'call_controller.dart';

class AudioIncomingCallScreen extends StatelessWidget {
  const AudioIncomingCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CallController controller = Get.find<CallController>();
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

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
          child: Obx(() {
            final name = controller.remoteName.value;
            final image = controller.remoteImage.value;

            return SafeArea(
              child: Column(
                children: [
                  SizedBox(height: 60),
                  Text(
                    AppConstants.incomingAudioCall.tr,
                    style: TextStyle(
                      color: customColors.onBoardDescColor,
                      fontSize: 16,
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
                                color: (customColors.successColor ?? Colors.green).withValues(alpha:0.3),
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
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone_in_talk,
                        color: customColors.successColor ?? Colors.green,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      Text(
                        AppConstants.calling.tr,
                        style: TextStyle(
                          color: customColors.successColor ?? Colors.green,
                          fontSize: 16,
                          fontFamily: FontConstant.archivoMedium,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  // Accept and Reject buttons with glassmorphism
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Reject button
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: controller.rejectIncomingCall,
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
                              child: Icon(
                                Icons.call_end,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            AppConstants.decline.tr,
                            style: TextStyle(
                              color: customColors.onBoardDescColor,
                              fontSize: 14,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                          ),
                        ],
                      ),
                      // Accept button
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: (){
                              controller.acceptIncomingCall(context);
                            },
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                color: customColors.successColor ?? Colors.green,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: (customColors.successColor ?? Colors.green).withValues(alpha:0.4),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.call,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            AppConstants.accept.tr,
                            style: TextStyle(
                              color: customColors.onBoardDescColor,
                              fontSize: 14,
                              fontFamily: FontConstant.archivoMedium,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ).paddingOnly(bottom: 60),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
