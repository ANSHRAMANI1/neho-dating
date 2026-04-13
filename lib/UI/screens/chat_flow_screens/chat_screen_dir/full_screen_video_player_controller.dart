import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class FullScreenVideoPlayerController extends GetxController {
  VideoPlayerController? videoController;
  ChewieController? chewieController;

  RxBool isInitialized = false.obs;
  RxBool hasError = false.obs;
  RxString errorMessage = ''.obs;

  RxList<String> videos = <String>[].obs;
  RxInt currentVideoIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitUp,
    ]);

    if (Get.arguments != null) {
      if (Get.arguments is String) {
        videos.value = [Get.arguments as String];
      } else if (Get.arguments is List<String>) {
        videos.value = Get.arguments as List<String>;
      }
    }

    if (videos.isNotEmpty) {
      initializeVideo(currentVideoIndex.value);
    }
  }

  Future<void> initializeVideo(int index) async {
    isInitialized.value = false;
    hasError.value = false;
    errorMessage.value = '';

    try {

      if (chewieController != null) {
        chewieController!.pause();
        chewieController!.dispose();
        chewieController = null;
      }

      if (videoController != null) {
        await videoController!.dispose();
        videoController = null;
      }

      await Future.delayed(Duration(milliseconds: 200));

      final videoPath = videos[index];
      log("🎬 Loading video: $videoPath");

      if (videoPath.startsWith('http://') || videoPath.startsWith('https://')) {
        videoController = VideoPlayerController.networkUrl(
          Uri.parse(videoPath),
          videoPlayerOptions: VideoPlayerOptions(
            mixWithOthers: false,
            allowBackgroundPlayback: false,
          ),
        );
      } else {
        final file = File(videoPath);
        if (!await file.exists()) {
          throw Exception('Video file not found');
        }
        videoController = VideoPlayerController.file(
          file,
          videoPlayerOptions: VideoPlayerOptions(
            mixWithOthers: false,
            allowBackgroundPlayback: false,
          ),
        );
      }

      // ✅ Initialize video controller
      await videoController!.initialize();

      log("✅ Video initialized");
      log("📐 Video size: ${videoController!.value.size.width}x${videoController!.value.size.height}");
      log("📐 Aspect ratio: ${videoController!.value.aspectRatio}");
      log("⏱️ Duration: ${videoController!.value.duration}");

      // ✅ Create Chewie controller (this fixes the black screen issue!)
      chewieController = ChewieController(
        videoPlayerController: videoController!,
        autoPlay: true,
        looping: false,
        allowFullScreen: false, // We're already fullscreen
        allowMuting: true,
        showControls: true,
        showControlsOnInitialize: true,
        autoInitialize: true,
        // ✅ CRITICAL: Use appropriate aspect ratio
        aspectRatio: videoController!.value.aspectRatio,
        // ✅ Error handling
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red),
                SizedBox(height: 16),
                Text(
                  'Video Error',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                SizedBox(height: 8),
                Text(
                  errorMessage,
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      );

      // ✅ Wait for proper rendering
      await Future.delayed(Duration(milliseconds: 300));

      isInitialized.value = true;
      update(); // Force rebuild

      log("✅ Video playing successfully");
    } catch (e, stackTrace) {
      log("❌ Video error: $e");
      log("Stack: $stackTrace");

      hasError.value = true;
      errorMessage.value = e.toString();
    }
  }

  void navigateVideo(int direction) {
    final newIndex = currentVideoIndex.value + direction;
    if (newIndex >= 0 && newIndex < videos.length) {
      currentVideoIndex.value = newIndex;
      initializeVideo(currentVideoIndex.value);
    }
  }

  @override
  void onClose() {
    // Restore system UI
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    chewieController?.dispose();
    videoController?.dispose();
    super.onClose();
  }
}
