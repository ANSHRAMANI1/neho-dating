import 'dart:async';
import 'dart:developer';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_compress/video_compress.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

mixin ChatVideoMixin on GetxController {
  final Map<String, String> videoThumbnailCache = {};
  final Map<String, int> videoDurationCache = {};

  RxDouble videoCompressProgress = 0.0.obs;
  RxBool isCompressingVideo = false.obs;
  RxString compressionStatus = 'Preparing video...'.obs;

  Future<String?> generateVideoThumbnail(String videoPath) async {
    try {
      log("📸 Generating thumbnail for: $videoPath");

      final tempDir = await getTemporaryDirectory();
      final thumbnailPath = '${tempDir.path}/thumb_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final thumbnail = await VideoThumbnail.thumbnailFile(
        video: videoPath,
        thumbnailPath: thumbnailPath,
        imageFormat: ImageFormat.JPEG,
        maxWidth: 200,
        quality: 75,
      );

      log("✅ Thumbnail generated");
      return thumbnail;
    } catch (e) {
      log("❌ Thumbnail generation error: $e");
      return null;
    }
  }

  Future<int?> getVideoDuration(String videoPath) async {
    try {
      final info = await VideoCompress.getMediaInfo(videoPath);
      final duration = info.duration?.toInt();
      return duration;
    } catch (e) {
      log("❌ Error getting video duration: $e");
      return null;
    }
  }

  Future<String?> compressVideo(String videoPath) async {
    Subscription? progressSubscription;

    try {
      isCompressingVideo.value = true;
      videoCompressProgress.value = 0.0;
      compressionStatus.value = 'Preparing video...';

      await VideoCompress.cancelCompression();
      await Future.delayed(Duration(milliseconds: 100));
      compressionStatus.value = 'Compressing video...';

      progressSubscription = VideoCompress.compressProgress$.subscribe((progress) {
        videoCompressProgress.value = progress / 100;
        compressionStatus.value = 'Compressing: ${progress.toStringAsFixed(0)}%';  // NEW
        log("📊 Compressing: ${progress.toStringAsFixed(1)}%");
      });

      final info = await VideoCompress.compressVideo(videoPath, quality: VideoQuality.MediumQuality, deleteOrigin: false);

      progressSubscription.unsubscribe();

      compressionStatus.value = 'Finalizing...';  // NEW
      await Future.delayed(Duration(milliseconds: 300));
      isCompressingVideo.value = false;

      if (info?.file != null) {
        log("✅ Video compressed");
        return info!.file!.path;
      }
      return null;
    } catch (e) {
      log("❌ Compression error: $e");
      progressSubscription?.unsubscribe();
      await VideoCompress.cancelCompression();
      isCompressingVideo.value = false;
      compressionStatus.value = 'Compression failed';
      return null;
    }
  }

  void disposeVideoResources() {
    videoThumbnailCache.clear();
    videoDurationCache.clear();
    VideoCompress.cancelCompression();
    VideoCompress.deleteAllCache();
  }
}