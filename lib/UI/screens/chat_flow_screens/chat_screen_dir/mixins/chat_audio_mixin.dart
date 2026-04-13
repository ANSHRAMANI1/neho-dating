import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

mixin ChatAudioMixin on GetxController {
  late RecorderController recorderController;
  late PlayerController playerController;

  RxInt playerVersion = 0.obs;
  RxBool audioRecording = false.obs;
  RxBool audioRecordingPlay = false.obs;
  RxString recordedFilePath = ''.obs;
  RxInt recordingSeconds = 0.obs;
  RxInt playbackPositionSeconds = 0.obs;
  RxInt playbackTotalSeconds = 0.obs;

  Timer? recordTimer;
  Timer? positionTrackingTimer;
  StreamSubscription? playerStateSubscription;
  StreamSubscription? playerCompletionSubscription;

  List<String> recordedSegments = [];

  void initializeAudioControllers() {
    recorderController = RecorderController();
    playerController = PlayerController();
    setupPlayerListeners();
  }

  void setupPlayerListeners() {
    playerStateSubscription?.cancel();
    playerCompletionSubscription?.cancel();

    playerStateSubscription = playerController.onPlayerStateChanged.listen((state) {
      final isPlaying = state == PlayerState.playing;
      if (audioRecordingPlay.value != isPlaying) {
        audioRecordingPlay.value = isPlaying;
        update();
      }
    });

    playerCompletionSubscription = playerController.onCompletion.listen((_) {

      playbackPositionSeconds.value = 0;
      positionTrackingTimer?.cancel();
      update();
    });
  }

  Future<void> toggleRecording() async {
    if (audioRecording.value) {
      await recorderController.stop();
      recordTimer?.cancel();
      audioRecording.value = false;

      await mergeAllSegments();
      update();
    } else {
      if (recordedSegments.isEmpty && recordingSeconds.value == 0) {
        await startNewRecording();
      } else {
        await resumeRecording();
      }
    }
  }

  Future<void> startNewRecording() async {
    try {
      if (playerController.playerState == PlayerState.playing) {
        await playerController.stopPlayer();
        positionTrackingTimer?.cancel();
      }

      final dir = await getTemporaryDirectory();
      final filePath = '${dir.path}/segment_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await recorderController.record(path: filePath);
      recordedSegments.add(filePath);
      audioRecording.value = true;
      recordingSeconds.value = 0;

      recordTimer = Timer.periodic(Duration(seconds: 1), (_) {
        recordingSeconds.value++;
      });

      log("🎤 Started recording");
      update();
    } catch (e) {
      log("❌ Start recording error: $e");
    }
  }

  Future<void> resumeRecording() async {
    try {
      final dir = await getTemporaryDirectory();
      final filePath = '${dir.path}/segment_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await recorderController.record(path: filePath);
      recordedSegments.add(filePath);
      audioRecording.value = true;

      recordTimer = Timer.periodic(Duration(seconds: 1), (_) {
        recordingSeconds.value++;
      });

      log("🎤 Resumed recording");
      update();
    } catch (e) {
      log("❌ Resume recording error: $e");
    }
  }

  Future<void> mergeAllSegments() async {
    if (recordedSegments.isEmpty) return;

    recordedFilePath.value = recordedSegments.last;

    for (int i = 0; i < recordedSegments.length - 1; i++) {
      await deleteFileIfExists(recordedSegments[i]);
    }

    await prepareMergedRecording();
  }

  Future<void> prepareMergedRecording() async {
    if (recordedFilePath.value.isEmpty) return;

    try {
      final file = File(recordedFilePath.value);
      if (!await file.exists()) return;

      await playerController.preparePlayer(path: recordedFilePath.value, shouldExtractWaveform: true, noOfSamples: 100);

      final durationInMillis = await playerController.getDuration(DurationType.max);
      playbackTotalSeconds.value = (durationInMillis / 1000).round();
      playbackPositionSeconds.value = 0;

      log("✅ Player ready");
      update();
    } catch (e) {
      log("❌ Prepare player error: $e");
    }
  }

  Future<void> deleteFileIfExists(String path) async {
    try {
      if (path.isEmpty) return;
      final f = File(path);
      if (await f.exists()) {
        await f.delete();
      }
    } catch (e) {
      log("❌ Delete file error: $e");
    }
  }

  Future<void> deleteRecording() async {
    try {
      if (playerController.playerState == PlayerState.playing) {
        await playerController.stopPlayer();
      }
      if (audioRecording.value) {
        await recorderController.stop();
      }

      recordTimer?.cancel();
      positionTrackingTimer?.cancel();

      if (recordedFilePath.value.isNotEmpty) {
        await deleteFileIfExists(recordedFilePath.value);
      }

      for (var segment in recordedSegments) {
        await deleteFileIfExists(segment);
      }
      recordedSegments.clear();

      playerController.dispose();
      playerController = PlayerController();
      playerVersion.value++;
      setupPlayerListeners();

      recordedFilePath.value = '';
      recordingSeconds.value = 0;
      playbackPositionSeconds.value = 0;
      playbackTotalSeconds.value = 0;
      audioRecording.value = false;
      audioRecordingPlay.value = false;
      (this as dynamic).sendButton.value = false;  // Access from main controller
      (this as dynamic).audioView.value = false;   // Hide audio view

      log("✅ Recording deleted");
      update();
    } catch (e) {
      log("❌ Delete recording error: $e");
    }
  }

  Future<void> playAudio() async {
    try {
      if (recordedFilePath.value.isEmpty) return;

      final file = File(recordedFilePath.value);
      if (!await file.exists()) return;

      if (playerController.playerState == PlayerState.playing) {
        await playerController.stopPlayer();
      }

      await playerController.preparePlayer(path: recordedFilePath.value, shouldExtractWaveform: false);

      await playerController.startPlayer(forceRefresh: true);
      audioRecordingPlay.value = true;
      startPositionTracking();

      update();
    } catch (e) {
      log("❌ Playback error: $e");
    }
  }

  Future<void> pauseAudio() async {
    try {
      await playerController.pausePlayer();
      audioRecordingPlay.value = false;
      positionTrackingTimer?.cancel();
      update();
    } catch (e) {
      log("❌ Pause error: $e");
    }
  }

  Future<void> togglePlayback() async {
    if (recordedFilePath.value.isEmpty || audioRecording.value) return;

    if (audioRecordingPlay.value) {
      await pauseAudio();
    } else {
      await playAudio();
    }
  }

  void startPositionTracking() {
    positionTrackingTimer?.cancel();

    positionTrackingTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) async {
      if (!audioRecordingPlay.value) {
        timer.cancel();
        return;
      }

      try {
        final currentPos = await playerController.getDuration(DurationType.current);
        final newSeconds = (currentPos / 1000).round();

        if (playbackPositionSeconds.value != newSeconds) {
          playbackPositionSeconds.value = newSeconds;
          update();
        }
      } catch (e) {
        timer.cancel();
      }
    });
  }

  Future<void> onAudioSendButtonTap() async {
    if (recordedFilePath.value.isNotEmpty && !audioRecording.value) {
      // Call sendMessage from main controller
    }
  }

  void disposeAudioControllers() {
    playerStateSubscription?.cancel();
    playerCompletionSubscription?.cancel();
    recorderController.dispose();
    playerController.dispose();
    recordTimer?.cancel();
    positionTrackingTimer?.cancel();
  }
}