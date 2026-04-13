import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:neho_app/Infrastructure/Commons/Constants/app_constants.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/qr_screen/qr_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:permission_handler/permission_handler.dart';

class QRScannerScreen extends GetView<QrController> {
  const QRScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        if (!controller.hasPermission.value) {
          return buildPermissionDenied();
        }

        return Stack(
          children: [
            // Scanner View
            MobileScanner(
              controller: controller.scannerController,
              onDetect: (BarcodeCapture barCodeCapture){
                controller.onQRCodeDetected(barCodeCapture, context);
              },
            ),

            // Overlay with scanning frame
            buildScannerOverlay(context),

          ],
        );
      }),
    );
  }

  Widget buildPermissionDenied() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.camera_alt_outlined,
              size: 100,
              color: Colors.grey,
            ),
            SizedBox(height: 20),
            Text(
              'Camera Permission Required',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Please enable camera permission to scan QR codes',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => openAppSettings(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: Text('Open Settings'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildScannerOverlay(context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
      ),
      child: Stack(
        children: [
          // Create a transparent hole in the center
          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.transparent,
                  width: 0,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  // Corner decorations
                  buildCorner(Alignment.topLeft),
                  buildCorner(Alignment.topRight),
                  buildCorner(Alignment.bottomLeft),
                  buildCorner(Alignment.bottomRight),

                  // Scanning animation line
                  ScanningLineAnimation(),
                ],
              ),
            ),
          ),

          // Instructions
          Positioned(
            bottom: 180,
            left: 0,
            right: 0,
            child: Column(
              children: [
                CustomBaseTextWidget(
                  title: AppConstants.scanToConnect.tr,
                  fontSize: 18,
                  titleColor: customColors.brandColor,
                  fontFamily: FontConstant.archivoBold,
                ),
                SizedBox(height: 10),
                CustomBaseTextWidget(
                  title: AppConstants.scanToConnectDesc.tr,
                  fontSize: 14,
                  titleColor: customColors.brandColor,
                  fontFamily: FontConstant.archivoRegular,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCorner(Alignment alignment) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
            border: Border(
              top: alignment == Alignment.topLeft || alignment == Alignment.topRight
                  ? BorderSide(color: Colors.white, width: 8)
                  : BorderSide.none,
              left: alignment == Alignment.topLeft || alignment == Alignment.bottomLeft
                  ? BorderSide(color: Colors.white, width: 8)
                  : BorderSide.none,
              bottom: alignment == Alignment.bottomLeft || alignment == Alignment.bottomRight
                  ? BorderSide(color: Colors.white, width: 8)
                  : BorderSide.none,
              right: alignment == Alignment.topRight || alignment == Alignment.bottomRight
                  ? BorderSide(color: Colors.white, width: 8)
                  : BorderSide.none,
            ),
            borderRadius: BorderRadius.only(
              topLeft: alignment == Alignment.topLeft ? Radius.circular(12) : Radius.circular(0),
              topRight: alignment == Alignment.topRight ? Radius.circular(12) : Radius.circular(0),
              bottomLeft: alignment == Alignment.bottomLeft ? Radius.circular(12) : Radius.circular(0),
              bottomRight: alignment == Alignment.bottomRight ? Radius.circular(12) : Radius.circular(0),
            )
        ),
      ),
    );
  }

}



class ScanningLineAnimation extends StatefulWidget {
  const ScanningLineAnimation({super.key});

  @override
  State<ScanningLineAnimation> createState() => ScanningLineAnimationState();
}

class ScanningLineAnimationState extends State<ScanningLineAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(); // This will repeat infinitely

    _animation = Tween<double>(begin: 0, end: 300).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          top: _animation.value,
          left: 0,
          right: 0,
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.purple,
                  Colors.transparent,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withValues(alpha:0.5),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}