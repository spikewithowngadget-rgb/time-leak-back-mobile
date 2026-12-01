import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:time_leak_flutter/core/resources/colors.dart';
import 'package:time_leak_flutter/core/resources/style.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';

class AudioPlayerWidget extends StatefulWidget {
  final String filePath;
  final bool compact;

  const AudioPlayerWidget({
    super.key,
    required this.filePath,
    this.compact = false,
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  late AudioPlayer _player;
  bool _isPlaying = false;
  bool _isSourceSet = false;
  bool _isUnavailable = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  late final List<double> _waveform;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();

    final random = Random();
    _waveform = List.generate(45, (i) {
      double multiplier = (i < 5 || i > 40)
          ? 0.3
          : (i < 10 || i > 35)
          ? 0.6
          : 1.0;
      return (random.nextDouble() * 0.7 + 0.3) * multiplier;
    });

    _player.onPlayerStateChanged.listen((s) {
      if (mounted) setState(() => _isPlaying = s == PlayerState.playing);
    }, onError: _handlePlayerError);

    _player.onDurationChanged.listen((d) {
      if (mounted) setState(() => _duration = d);
    }, onError: _handlePlayerError);

    _player.onPositionChanged.listen((p) {
      if (mounted) setState(() => _position = p);
    }, onError: _handlePlayerError);

    _player.onPlayerComplete.listen((_) {
      if (mounted) {
        setState(() {
          _position = Duration.zero;
          _isPlaying = false;
          _isSourceSet = false;
        });
      }
    }, onError: _handlePlayerError);
  }

  /// Путь мог поменяться на том же месте в дереве — например, аудио-заголовок
  /// заметки перезаписали новой записью. State при этом переиспользуется,
  /// поэтому сбрасываем источник, иначе плеер играл бы прежний файл.
  @override
  void didUpdateWidget(AudioPlayerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.filePath == widget.filePath) return;
    _player.stop();
    setState(() {
      _isSourceSet = false;
      _isPlaying = false;
      _isUnavailable = false;
      _duration = Duration.zero;
      _position = Duration.zero;
    });
  }

  /// audioplayers отдаёт ошибки платформы асинхронно, через свои стримы.
  /// Без onError они всплывают как Unhandled Exception, даже если сам вызов
  /// setSource обёрнут в try/catch.
  void _handlePlayerError(Object error, StackTrace stackTrace) {
    debugPrint('AudioPlayerWidget: ошибка плеера на ${widget.filePath}: $error');
    _isSourceSet = false;
    if (mounted) {
      setState(() {
        _isUnavailable = true;
        _isPlaying = false;
      });
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _playPause() async {
    if (_isPlaying) {
      await _player.pause();
      return;
    }

    // Файла может не быть: запись оборвалась, файл удалён, либо в базе остался
    // путь из старого контейнера приложения. Плеер на это отвечает
    // PlatformException, поэтому проверяем сами и не даём ему упасть.
    final file = MediaPaths.playableFile(widget.filePath);
    if (file == null) {
      if (mounted) setState(() => _isUnavailable = true);
      return;
    }

    try {
      if (!_isSourceSet) {
        await _player.setSource(DeviceFileSource(file.path));
        _isSourceSet = true;
      }
      await _player.resume();
      if (mounted && _isUnavailable) setState(() => _isUnavailable = false);
    } catch (e) {
      debugPrint('AudioPlayerWidget: не удалось открыть ${file.path}: $e');
      _isSourceSet = false;
      if (mounted) setState(() => _isUnavailable = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    double progress = _duration.inMilliseconds > 0
        ? _position.inMilliseconds / _duration.inMilliseconds
        : 0.0;

    final vPad = widget.compact ? 4.0 : 8.0;
    final iconSize = widget.compact ? 22.0 : 26.0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9, vertical: vPad),
      decoration: BoxDecoration(color: AppColors.brandColor, borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              _isUnavailable
                  ? Icons.error_outline
                  : (_isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill),
              color: _isUnavailable ? AppColors.black.withValues(alpha: 0.3) : AppColors.brandColor2,
              size: iconSize,
            ),
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(minWidth: iconSize + 12, minHeight: iconSize + 12),
            onPressed: _playPause,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapDown: (details) {
                    final double rel = details.localPosition.dx / constraints.maxWidth;
                    final seekMs = (_duration.inMilliseconds * rel).toInt();
                    _player.seek(Duration(milliseconds: seekMs));
                  },
                  child: SizedBox(
                    height: widget.compact ? 28 : 40,
                    child: CustomPaint(
                      painter: WaveformPainter(
                        progress: progress,
                        activeColor: AppColors.black,
                        inactiveColor: AppColors.black.withValues(alpha: 0.2),
                        waveform: _waveform,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Text(
            _isUnavailable ? "--:--" : _formatDuration(_duration - _position),
            style: AppStyle.style(widget.compact ? 13 : 16, color: AppColors.black),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration d) {
    if (d.isNegative) return "00:00";
    String two(int n) => n.toString().padLeft(2, "0");
    return "${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}";
  }
}

class WaveformPainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color inactiveColor;
  final List<double> waveform;

  WaveformPainter({
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
    required this.waveform,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    final double spacing = size.width / (waveform.length - 1);

    for (int i = 0; i < waveform.length; i++) {
      paint.color = (i / waveform.length) <= progress ? activeColor : inactiveColor;
      final double h = waveform[i] * size.height;
      canvas.drawLine(
        Offset(i * spacing, (size.height - h) / 2),
        Offset(i * spacing, (size.height + h) / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(WaveformPainter old) => old.progress != progress;
}
