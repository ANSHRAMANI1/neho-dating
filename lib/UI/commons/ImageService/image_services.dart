import 'dart:developer';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/method_constants.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../../../infrastructure/commons/constants/app_constants.dart';

class ImageDownloadService extends GetxService {
  final Dio _dio = Dio();

  // Download image and save to gallery
  Future<bool> downloadImage(String imageUrl, BuildContext context , {String? fileName}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    try {
      // Request storage permission
      final hasPermission = await _requestStoragePermission();
      if (!hasPermission) {
        if (context.mounted) {
          MethodConstants.showCustomToastNotification(
            message: AppConstants.deviceLogout.tr,
            status: 0,
            title: AppConstants.permissionDenied.tr,
            toastColor: customColors.successColor!,
            context: context,
          );
        }
        return false;
      }

      // Show loading
      if (context.mounted) {
        MethodConstants.showCustomToastNotification(
          message: "",
          status: 0,
          title: AppConstants.downloading.tr,
          toastColor: customColors.successColor!,
          context: context,
        );
      }

      // Download image to temporary file
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/${fileName ?? 'image_${DateTime.now().millisecondsSinceEpoch}.png'}';

      await _dio.download(imageUrl, filePath);

      // Save to gallery using Gal
      await Gal.putImage(filePath);
      if (context.mounted) {
        MethodConstants.showCustomToastNotification(
          message: AppConstants.imageSaved.tr,
          status: 0,
          title: AppConstants.successText.tr,
          toastColor: customColors.successColor!,
          context: context,
        );
      }

      return true;
    } catch (e) {
      Get.back(); // Close loading dialog if open
      log('Error downloading image: $e');
      if (context.mounted) {
        MethodConstants.showCustomToastNotification(
          message: "Failed to download image: ${e.toString()}",
          status: 0,
          title: AppConstants.error.tr,
          toastColor: customColors.successColor!,
          context: context,
        );
      }
      return false;
    }
  }
  // Share image from URL
  Future<bool> shareImage(String imageUrl, BuildContext context, {String? text}) async {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;

    try {
      // Show loading
      if (context.mounted) {
        MethodConstants.showCustomToastNotification(
          message: "",
          status: 0,
          title: AppConstants.sharePrepare.tr,
          toastColor: customColors.successColor!,
          context: context,
        );
      }

      // Download image to cache
      final file = await DefaultCacheManager().getSingleFile(imageUrl);

      Get.back(); // Close loading dialog

      // Share the file
      final result = await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          title: text ?? 'Check out my profile on NehoDating!',
        )
      );

      if (result.status == ShareResultStatus.success) {
        log('Image shared successfully');
        return true;
      }

      return false;
    } catch (e) {
      // Close loading dialog if open
      log('Error sharing image: $e');
      if (context.mounted) {
        MethodConstants.showCustomToastNotification(
          message: 'Failed to share image: ${e.toString()}',
          status: 0,
          title: AppConstants.error.tr,
          toastColor: customColors.successColor!,
          context: context,
        );
      }
      return false;
    }
  }

  // Share text with link
  Future<void> shareLink(String link, {String? text}) async {
    try {
      await SharePlus.instance.share(
          ShareParams(
            text: 'NehoDating Profile',
            title: text ?? 'Check out my profile: $link',
          )
      );
    } catch (e) {
      log('Error sharing link: $e');
      Get.snackbar(
        'Error',
        'Failed to share link',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Request storage permission
  Future<bool> _requestStoragePermission() async {
    if (Platform.isAndroid) {
      // Android 13+ uses different permissions
      final androidInfo = await DeviceInfoPlugin().androidInfo;

      if (androidInfo.version.sdkInt >= 33) {
        // Android 13+
        final status = await Permission.photos.request();
        return status.isGranted;
      } else {
        // Android 12 and below
        final status = await Permission.storage.request();

        if (status.isDenied) {
          final result = await Permission.storage.request();
          return result.isGranted;
        }

        if (status.isPermanentlyDenied) {
          _showPermissionDialog();
          return false;
        }

        return status.isGranted;
      }
    } else if (Platform.isIOS) {
      final status = await Permission.photosAddOnly.request();

      if (status.isDenied) {
        final result = await Permission.photosAddOnly.request();
        return result.isGranted;
      }

      if (status.isPermanentlyDenied) {
        _showPermissionDialog();
        return false;
      }

      return status.isGranted;
    }

    return false;
  }

  void _showPermissionDialog() {
    Get.defaultDialog(
      title: 'Storage Permission Required',
      middleText: 'Please enable storage permission from settings to save images',
      textConfirm: 'Open Settings',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      buttonColor: Colors.purple,
      onConfirm: () {
        Get.back();
        openAppSettings();
      },
    );
  }

  // Download and get file path (useful for custom operations)
  Future<File?> downloadImageToFile(String imageUrl, {String? fileName}) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/${fileName ?? 'image_${DateTime.now().millisecondsSinceEpoch}.png'}';

      await _dio.download(imageUrl, filePath);

      return File(filePath);
    } catch (e) {
      log('Error downloading image to file: $e');
      return null;
    }
  }
}