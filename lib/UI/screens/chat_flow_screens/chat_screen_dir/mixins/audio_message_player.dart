import 'dart:async';
import 'dart:developer';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/UI/commons/text_widgets/base/custom_base_text_widget.dart';
import 'package:neho_app/UI/screens/chat_flow_screens/chat_screen_dir/chat_screen_controller.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';



class AudioMessagePlayer extends StatefulWidget {
  final ChatMessage message;
  final MyCustomColors colors;

  const AudioMessagePlayer({super.key, required this.message, required this.colors});

  @override
  State<AudioMessagePlayer> createState() => _AudioMessagePlayerState();
}

class _AudioMessagePlayerState extends State<AudioMessagePlayer> {
  late PlayerController _playerController;
  bool _isPlaying = false;
  int _currentPosition = 0;
  int _totalDuration = 0;
  Timer? _positionTimer;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    _playerController = PlayerController();

    _playerController.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
        });

        if (state == PlayerState.stopped) {
          _positionTimer?.cancel();
          if (mounted) {
            setState(() {
              _currentPosition = _totalDuration;
              _isPlaying = false;
            });
          }
        }
      }
    });
    _playerController.onCompletion.listen((_) {
      if (mounted) {
        _positionTimer?.cancel();
        setState(() {
          _isPlaying = false;
          _currentPosition = _totalDuration;
        });
      }
    });

    if (widget.message.filePath != null && widget.message.filePath!.isNotEmpty) {
      try {
        await _playerController.preparePlayer(path: widget.message.filePath!, shouldExtractWaveform: true, noOfSamples: 100);

        final duration = await _playerController.getDuration(DurationType.max);
        if (mounted) {
          setState(() {
            _totalDuration = (duration / 1000).round();
          });
        }
      } catch (e) {
        log("Error preparing audio player: $e");
      }
    }
  }

  void _startPositionTracking() {
    _positionTimer?.cancel();
    _positionTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) async {
      if (!_isPlaying) {
        timer.cancel();
        return;
      }

      try {
        final currentPos = await _playerController.getDuration(DurationType.current);
        final maxPos = await _playerController.getDuration(DurationType.max);
        final newSeconds = (currentPos / 1000).round();

        if (mounted && _currentPosition != newSeconds) {
          setState(() {
            _currentPosition = newSeconds;
          });
        }

        if (currentPos >= maxPos - 100) {
          timer.cancel();
          if (mounted) {
            setState(() {
              _isPlaying = false;
              _currentPosition = _totalDuration;
            });
          }
        }
      } catch (e) {
        timer.cancel();
      }
    });
  }

  Future<void> _togglePlayback() async {
    try {
      if (_isPlaying) {
        await _playerController.pausePlayer();
        _positionTimer?.cancel();
      } else {
        if (_currentPosition >= _totalDuration - 1) {
          await _playerController.stopPlayer();
          await _playerController.preparePlayer(path: widget.message.filePath!, shouldExtractWaveform: true, noOfSamples: 100);
          setState(() {
            _currentPosition = 0;
          });
        }

        await _playerController.startPlayer(forceRefresh: true);
        _startPositionTracking();
      }
    } catch (e) {
      log("Error toggling playback: $e");
    }
  }

  String _formatDuration(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  void dispose() {
    _positionTimer?.cancel();
    _playerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displaySeconds = _totalDuration - _currentPosition;
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: _togglePlayback,
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: SvgPicture.asset(
                    _isPlaying ? ImageConstants.chatPauseAudioIcon : ImageConstants.chatPlayAudioIcon,
                    colorFilter: ColorFilter.mode(customColors.onBoardTitleColor!, BlendMode.srcIn),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: AudioFileWaveforms(
                    size: const Size(double.infinity, 40),
                    playerController: _playerController,
                    playerWaveStyle: PlayerWaveStyle(
                      fixedWaveColor: widget.colors.onBoardDescColor!.withValues(alpha: 0.3),
                      liveWaveColor: widget.colors.onBoardTitleColor!,
                      scaleFactor: 100,
                      spacing: 6,
                      waveThickness: 2,
                      showSeekLine: true,
                      seekLineColor: widget.colors.onBoardTitleColor!,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomBaseTextWidget(
                title: _formatDuration(displaySeconds > 0 ? displaySeconds : 0),
                fontSize: 12,
                fontFamily: FontConstant.archivoMedium,
                titleColor: widget.colors.onBoardDescColor,
              ).paddingSymmetric(horizontal: 30),
              CustomBaseTextWidget(
                title: _formatDuration(_totalDuration),
                fontSize: 12,
                fontFamily: FontConstant.archivoMedium,
                titleColor: widget.colors.onBoardDescColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}