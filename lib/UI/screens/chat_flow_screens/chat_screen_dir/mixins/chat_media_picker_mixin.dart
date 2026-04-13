import 'dart:developer';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart' show Dio;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

mixin ChatMediaPickerMixin on GetxController {
  final ImagePicker picker = ImagePicker();

  final RxList<XFile> uploadedPhotos = <XFile>[].obs;
  final RxList<XFile> uploadedVideos = <XFile>[].obs;
  final RxList<PlatformFile> uploadedFiles = <PlatformFile>[].obs;

  RxBool sendButton = false.obs;
  RxBool fileTypeInput = false.obs;

  Future<void> pickFromCamera() async {
    try {
      final XFile? file = await picker.pickImage(source: ImageSource.camera, imageQuality: 80);
      if (file != null) {
        uploadedPhotos.add(file);
        sendButton.value = true;
        fileTypeInput.value = false;
        update();
      }
    } catch (e) {
      log("❌ Camera error: $e");
      Get.snackbar('Error', 'Failed to access camera: $e');
    }
  }

  Future<void> pickFromGallery() async {
    final List<XFile> files = await picker.pickMultiImage(imageQuality: 80);
    if (files.isNotEmpty) {
      uploadedPhotos.addAll(files);
      sendButton.value = true;
      fileTypeInput.value = false;
      update();
    }
  }

  Future<void> pickFilesFromDevice({bool allowMultiple = true, List<String>? allowedExtensions}) async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: allowMultiple,
      type: allowedExtensions == null ? FileType.any : FileType.custom,
      allowedExtensions: allowedExtensions,
    );

    if (result != null && result.files.isNotEmpty) {
      uploadedFiles.addAll(result.files);
      sendButton.value = true;
      fileTypeInput.value = false;
      update();
    }
  }

  void removePhotoAt(int index) {
    if (index >= 0 && index < uploadedPhotos.length) {
      uploadedPhotos.removeAt(index);
      updateSendFlagAfterRemoves();
    }
  }

  void removeVideoAt(int index) {
    if (index >= 0 && index < uploadedVideos.length) {
      uploadedVideos.removeAt(index);
      updateSendFlagAfterRemoves();
    }
  }

  void removeFileAt(int index) {
    if (index >= 0 && index < uploadedFiles.length) {
      uploadedFiles.removeAt(index);
      updateSendFlagAfterRemoves();
    }
  }

  void updateSendFlagAfterRemoves() {
    final bool hasAny = uploadedPhotos.isNotEmpty || uploadedVideos.isNotEmpty || uploadedFiles.isNotEmpty;
    sendButton.value = hasAny;
    if (!hasAny) fileTypeInput.value = false;
    update();
  }

  Future<void> downloadImage(String imagePath, BuildContext context) async {
    try {
      log("📥 Downloading image: $imagePath");

      bool hasPermission = await requestPermission();
      if (!hasPermission) {
        throw Exception('Storage permission denied');
      }

      String filePath;

      if (imagePath.startsWith('http')) {
        final dio = Dio();
        final tempDir = await getTemporaryDirectory();
        final fileName = 'neho_${DateTime.now().millisecondsSinceEpoch}.jpg';
        filePath = '${tempDir.path}/$fileName';

        await dio.download(imagePath, filePath);
      } else {
        filePath = imagePath;

        final file = File(filePath);
        if (!await file.exists()) {
          throw Exception('File not found');
        }
      }

      await Gal.putImage(filePath);
      log("✅ Image saved");

      if (imagePath.startsWith('http')) {
        final tempFile = File(filePath);
        if (await tempFile.exists()) {
          await tempFile.delete();
        }
      }
    } catch (e) {
      log("❌ Download image error: $e");
      rethrow;
    }
  }

  Future<void> downloadVideo(String videoPath, BuildContext context) async {
    try {
      log("📥 Downloading video: $videoPath");

      bool hasPermission = await requestPermission();
      if (!hasPermission) {
        throw Exception('Storage permission denied');
      }

      String filePath;

      if (videoPath.startsWith('http')) {
        final dio = Dio();
        final tempDir = await getTemporaryDirectory();
        final fileName = 'neho_video_${DateTime.now().millisecondsSinceEpoch}.mp4';
        filePath = '${tempDir.path}/$fileName';

        await dio.download(videoPath, filePath);
      } else {
        filePath = videoPath;

        final file = File(filePath);
        if (!await file.exists()) {
          throw Exception('Video file not found');
        }
      }

      await Gal.putVideo(filePath);
      log("✅ Video saved");

      if (videoPath.startsWith('http')) {
        final tempFile = File(filePath);
        if (await tempFile.exists()) {
          await tempFile.delete();
        }
      }
    } catch (e) {
      log("❌ Download video error: $e");
      rethrow;
    }
  }

  Future<bool> requestPermission() async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;

      if (androidInfo.version.sdkInt <= 32) {
        final status = await Permission.storage.request();
        return status.isGranted;
      } else {
        final status = await Permission.photos.request();
        return status.isGranted;
      }
    } else if (Platform.isIOS) {
      final status = await Permission.photos.request();
      return status.isGranted;
    }

    return true;
  }
}