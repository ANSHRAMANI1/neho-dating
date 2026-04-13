
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'full_screen_video_player_controller.dart';
import 'package:chewie/chewie.dart';


class FullScreenVideoPlayerScreen extends GetView<FullScreenVideoPlayerController> {
  const FullScreenVideoPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FullScreenVideoPlayerController>(
      init: FullScreenVideoPlayerController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [

              Center(
                child: Obx(() {
                  if (controller.hasError.value) {
                    return _buildErrorWidget(controller);
                  } else if (!controller.isInitialized.value || controller.chewieController == null) {
                    return _buildLoadingWidget();
                  } else {
                    // ✅ USE CHEWIE (Fixes black screen!)
                    return Chewie(controller: controller.chewieController!);
                  }
                }),
              ),


              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Back Button
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(Icons.arrow_back, color: Colors.white, size: 28),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withValues(alpha: 5),
                          ),
                        ),

                        // Counter (if multiple videos)
                        if (controller.videos.length > 1)
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 7),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              '${controller.currentVideoIndex.value + 1}/${controller.videos.length}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),


              if (controller.videos.length > 1)
                Obx(() => Positioned.fill(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Previous
                      if (controller.currentVideoIndex.value > 0)
                        GestureDetector(
                          onTap: () => controller.navigateVideo(-1),
                          child: Container(
                            width: 60,
                            height: double.infinity,
                            color: Colors.transparent,
                            child: Center(
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 6),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        SizedBox(width: 60),

                      // Next
                      if (controller.currentVideoIndex.value < controller.videos.length - 1)
                        GestureDetector(
                          onTap: () => controller.navigateVideo(1),
                          child: Container(
                            width: 60,
                            height: double.infinity,
                            color: Colors.transparent,
                            child: Center(
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 6),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                        )
                      else
                        SizedBox(width: 60),
                    ],
                  ),
                )),
            ],
          ),
        );
      },
    );
  }


  Widget _buildErrorWidget(FullScreenVideoPlayerController controller) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, size: 64, color: Colors.red),
        SizedBox(height: 16),
        Text(
          'Failed to load video',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        SizedBox(height: 8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            controller.errorMessage.value.isEmpty
                ? 'Unknown error'
                : controller.errorMessage.value,
            style: TextStyle(color: Colors.white70, fontSize: 12),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(height: 24),
        ElevatedButton(
          onPressed: () => controller.initializeVideo(controller.currentVideoIndex.value),
          child: Text('Retry'),
        ),
      ],
    );
  }


  Widget _buildLoadingWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircularProgressIndicator(color: Colors.white),
        SizedBox(height: 16),
        Text(
          'Loading video...',
          style: TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
