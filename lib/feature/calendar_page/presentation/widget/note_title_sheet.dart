import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:time_leak_flutter/core/extension/l10n_ext.dart';
import 'package:time_leak_flutter/core/resources/colors.dart';
import 'package:time_leak_flutter/core/resources/style.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/calendar_page/presentation/widget/audio_player_widget.dart';
import 'package:time_leak_flutter/feature/notification/reminder_schedule.dart';

class NoteTitleResult {
  final String title;
  final String lifecycle;
  final String? recurrenceRule;
  final String? titleAudioPath;
  final int? reminderDays;

  /// Пользователь удалил ранее записанное аудио-заголовок и не записал новое.
  final bool removeTitleAudio;

  NoteTitleResult({
    required this.title,
    this.lifecycle = 'one_time',
    this.recurrenceRule,
    this.titleAudioPath,
    this.reminderDays,
    this.removeTitleAudio = false,
  });
}

class NoteTitleSheet extends StatefulWidget {
  final String defaultTitle;
  final String? initialTitle;
  final String initialLifecycle;
  final String? initialRecurrenceRule;
  final String? initialTitleAudioPath;

  /// Режим редактирования существующей заметки: вместо «Пропустить» —
  /// «Отмена», напоминание настраивается отдельным диалогом.
  final bool isEditing;

  const NoteTitleSheet({
    super.key,
    required this.defaultTitle,
    this.initialTitle,
    this.initialLifecycle = 'one_time',
    this.initialRecurrenceRule,
    this.initialTitleAudioPath,
    this.isEditing = false,
  });

  static Future<NoteTitleResult?> show(
    BuildContext context, {
    required String defaultTitle,
    String? initialTitle,
    String initialLifecycle = 'one_time',
    String? initialRecurrenceRule,
    String? initialTitleAudioPath,
    bool isEditing = false,
  }) {
    return showModalBottomSheet<NoteTitleResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: NoteTitleSheet(
          defaultTitle: defaultTitle,
          initialTitle: initialTitle,
          initialLifecycle: initialLifecycle,
          initialRecurrenceRule: initialRecurrenceRule,
          initialTitleAudioPath: initialTitleAudioPath,
          isEditing: isEditing,
        ),
      ),
    );
  }

  @override
  State<NoteTitleSheet> createState() => _NoteTitleSheetState();
}

class _NoteTitleSheetState extends State<NoteTitleSheet> {
  late final TextEditingController _titleController;
  late String _lifecycle;
  String? _recurrenceRule;

  // Audio recording
  final AudioRecorder _audioRecorder = AudioRecorder();
  bool _isRecording = false;
  int _recordSeconds = 0;
  Timer? _recordTimer;
  String? _recordedAudioPath;
  bool _hasRecordedAudio = false;

  /// Аудио, которое уже сохранено у заметки (режим редактирования).
  String? _existingAudioPath;
  bool _removeExistingAudio = false;

  // Reminder
  int _reminderDays = 1;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle ?? widget.defaultTitle);
    _lifecycle = widget.initialLifecycle;
    _recurrenceRule = widget.initialRecurrenceRule;
    final existing = widget.initialTitleAudioPath;
    _existingAudioPath = existing != null && existing.isNotEmpty ? existing : null;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _recordTimer?.cancel();
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      if (status.isPermanentlyDenied) await openAppSettings();
      return;
    }

    try {
      final directory = await getTemporaryDirectory();
      final path = '${directory.path}/title_audio_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await _audioRecorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: path,
      );

      _recordSeconds = 0;
      setState(() => _isRecording = true);

      _recordTimer?.cancel();
      _recordTimer = Timer.periodic(const Duration(seconds: 1), (t) {
        _recordSeconds++;
        setState(() {});
        if (_recordSeconds >= 30) {
          _stopRecording();
        }
      });
    } catch (_) {}
  }

  Future<void> _stopRecording() async {
    _recordTimer?.cancel();
    final path = await _audioRecorder.stop();

    // Оборвавшаяся запись (например, нет места на устройстве) даёт файл с
    // одним заголовком — его нельзя ни воспроизвести, ни сохранить.
    final bool isUsable = path != null && await MediaPaths.hasPlayableSize(path);
    if (path != null && !isUsable) {
      debugPrint('_stopRecording: запись оборвалась, файл непригоден: $path');
      try {
        await File(path).delete();
      } catch (_) {}
    }

    if (!mounted) return;
    setState(() {
      _isRecording = false;
      if (isUsable) {
        _recordedAudioPath = path;
        _hasRecordedAudio = true;
      }
    });
  }

  void _removeRecording() {
    setState(() {
      _recordedAudioPath = null;
      _hasRecordedAudio = false;
    });
  }

  void _removeExisting() {
    setState(() {
      _existingAudioPath = null;
      _removeExistingAudio = true;
    });
  }

  void _onSave() {
    final titleText = _titleController.text.trim();
    final title = titleText.isEmpty ? widget.defaultTitle : titleText;
    Navigator.of(context).pop(NoteTitleResult(
      title: title,
      lifecycle: _lifecycle,
      recurrenceRule: _lifecycle == 'recurring' ? _recurrenceRule : null,
      titleAudioPath: _recordedAudioPath,
      reminderDays: widget.isEditing ? null : _reminderDays,
      removeTitleAudio: _removeExistingAudio && _recordedAudioPath == null,
    ));
  }

  void _onSkip() {
    Navigator.of(context).pop(NoteTitleResult(
      title: widget.defaultTitle,
      lifecycle: _lifecycle,
      recurrenceRule: _lifecycle == 'recurring' ? _recurrenceRule : null,
      reminderDays: _reminderDays,
    ));
  }

  String _formatSeconds(int s) =>
      "${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.widthByContext(20),
            context.heightByContext(16),
            context.widthByContext(20),
            context.heightByContext(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.grey,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: context.heightByContext(16)),
              Text(
                widget.isEditing ? context.l10n.note_editHeading : context.l10n.note_titleHeading,
                style: AppStyle.style(
                  context.widthByContext(18),
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: context.heightByContext(12)),

              // Title input + mic button
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _titleController,
                      maxLength: 200,
                      style: AppStyle.style(15, color: AppColors.black),
                      decoration: InputDecoration(
                        hintText: widget.defaultTitle,
                        hintStyle: AppStyle.style(15, color: AppColors.grey),
                        counterText: '',
                        filled: true,
                        fillColor: AppColors.brandColor,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _buildMicButton(),
                ],
              ),

              // Recording indicator
              if (_isRecording) ...[
                SizedBox(height: context.heightByContext(10)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.brandColor2.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.l10n.note_recordingProgress(_formatSeconds(_recordSeconds), '00:30'),
                        style: AppStyle.style(14, fontWeight: FontWeight.w600, color: AppColors.black),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: _stopRecording,
                        child: const Icon(Icons.stop_circle_outlined, color: Colors.red, size: 28),
                      ),
                    ],
                  ),
                ),
              ],

              // Уже сохранённое аудио заметки — пока не записали новое
              if (_existingAudioPath != null && !_hasRecordedAudio && !_isRecording) ...[
                SizedBox(height: context.heightByContext(10)),
                Row(
                  children: [
                    Expanded(child: AudioPlayerWidget(filePath: _existingAudioPath!, compact: true)),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _removeExisting,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                      ),
                    ),
                  ],
                ),
              ],

              // Recorded audio preview
              if (_hasRecordedAudio && _recordedAudioPath != null && !_isRecording) ...[
                SizedBox(height: context.heightByContext(10)),
                Row(
                  children: [
                    Expanded(child: AudioPlayerWidget(filePath: _recordedAudioPath!, compact: true)),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _removeRecording,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                      ),
                    ),
                  ],
                ),
              ],

              SizedBox(height: context.heightByContext(16)),
              const Divider(height: 1),
              SizedBox(height: context.heightByContext(16)),

              // Lifecycle selector
              Text(
                context.l10n.note_typeHeading,
                style: AppStyle.style(
                  context.widthByContext(16),
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: context.heightByContext(10)),
              Row(
                children: [
                  Expanded(child: _buildLifecycleChip(context.l10n.note_typeOneTime, 'one_time')),
                  const SizedBox(width: 10),
                  Expanded(child: _buildLifecycleChip(context.l10n.note_typeRecurring, 'recurring')),
                ],
              ),

              // Recurrence rule picker
              if (_lifecycle == 'recurring') ...[
                SizedBox(height: context.heightByContext(12)),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildRecurrenceChip(context.l10n.calendar_reminderLabel_yearly, 'FREQ=YEARLY'),
                    _buildRecurrenceChip(context.l10n.calendar_reminderLabel_monthly, 'FREQ=MONTHLY'),
                    _buildRecurrenceChip(context.l10n.note_recurrenceWeekly, 'FREQ=WEEKLY'),
                    _buildRecurrenceChip(context.l10n.calendar_reminderLabel_quarterly, quarterlyRule),
                  ],
                ),
              ],

              if (!widget.isEditing) ...[
              SizedBox(height: context.heightByContext(16)),
              const Divider(height: 1),
              SizedBox(height: context.heightByContext(16)),

              // Reminder section
              Text(
                context.l10n.calendar_reminderDialog_title,
                style: AppStyle.style(
                  context.widthByContext(16),
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: context.heightByContext(4)),
              Text(
                context.l10n.note_reminderDaysHint,
                style: AppStyle.style(13, color: AppColors.grey),
              ),
              SizedBox(height: context.heightByContext(8)),
              _ReminderDayWheel365(
                selectedDays: _reminderDays,
                onChanged: (days) => setState(() => _reminderDays = days),
              ),
              Center(
                child: Text(
                  context.l10n.note_daysCount(_reminderDays),
                  style: AppStyle.style(
                    14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brandColor1,
                  ),
                ),
              ),
              ],

              SizedBox(height: context.heightByContext(20)),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: OutlinedButton(
                        onPressed: _isRecording
                            ? null
                            : (widget.isEditing ? () => Navigator.of(context).pop() : _onSkip),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.brandColor1),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text(
                          widget.isEditing ? context.l10n.drawer_logoutConfirmCancel : context.l10n.onboarding_skip,
                          style: AppStyle.style(14, fontWeight: FontWeight.w600, color: AppColors.brandColor1),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        onPressed: _isRecording ? null : _onSave,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.buttonColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: Text(
                          context.l10n.calendar_reminderDialog_save,
                          style: AppStyle.style(14, fontWeight: FontWeight.bold, color: AppColors.black),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMicButton() {
    return GestureDetector(
      onTap: _isRecording ? _stopRecording : _startRecording,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: _isRecording ? Colors.red.withValues(alpha: 0.15) : AppColors.brandColor2.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          _isRecording ? Icons.stop_rounded : Icons.mic_rounded,
          color: _isRecording ? Colors.red : AppColors.brandColor1,
          size: 24,
        ),
      ),
    );
  }

  Widget _buildLifecycleChip(String label, String value) {
    final selected = _lifecycle == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _lifecycle = value;
          if (value == 'recurring' && _recurrenceRule == null) {
            _recurrenceRule = 'FREQ=YEARLY';
          }
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.brandColor2.withValues(alpha: 0.5) : AppColors.brandColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.buttonColor : AppColors.brandColor1.withValues(alpha: 0.3),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: AppStyle.style(
              14,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: AppColors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecurrenceChip(String label, String rule) {
    final selected = _recurrenceRule == rule;
    return GestureDetector(
      onTap: () => setState(() => _recurrenceRule = rule),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.brandColor2.withValues(alpha: 0.5) : AppColors.brandColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.buttonColor : AppColors.brandColor1.withValues(alpha: 0.3),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Text(
          label,
          style: AppStyle.style(
            13,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            color: AppColors.black,
          ),
        ),
      ),
    );
  }
}

const int _wheelMinDays = 1;
const int _wheelMaxDays = reminderMaxDays;

class _ReminderDayWheel365 extends StatefulWidget {
  const _ReminderDayWheel365({
    required this.selectedDays,
    required this.onChanged,
  });

  final int selectedDays;
  final ValueChanged<int> onChanged;

  @override
  State<_ReminderDayWheel365> createState() => _ReminderDayWheel365State();
}

class _ReminderDayWheel365State extends State<_ReminderDayWheel365> {
  static const double _itemWidth = 72;
  static const double _wheelHeight = 80;
  static const double _highlightWidth = 80;

  late final ScrollController _controller;
  late int _selectedDays;
  bool _snapping = false;
  bool _scrollingFromExternal = false;

  @override
  void initState() {
    super.initState();
    _selectedDays = widget.selectedDays.clamp(_wheelMinDays, _wheelMaxDays);
    _controller = ScrollController(initialScrollOffset: (_selectedDays - _wheelMinDays) * _itemWidth);
    _controller.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(_ReminderDayWheel365 oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedDays == widget.selectedDays || _snapping) return;

    final clamped = widget.selectedDays.clamp(_wheelMinDays, _wheelMaxDays);
    _selectedDays = clamped;
    _scrollToDays(clamped, animate: true).then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_controller.hasClients || _snapping || _scrollingFromExternal) return;
    final index = (_controller.offset / _itemWidth).round().clamp(0, _wheelMaxDays - _wheelMinDays);
    final days = index + _wheelMinDays;
    if (days != _selectedDays) {
      setState(() => _selectedDays = days);
      widget.onChanged(days);
    } else {
      setState(() {});
    }
  }

  Future<void> _scrollToDays(int days, {bool animate = false}) async {
    if (!_controller.hasClients) return;
    final index = days.clamp(_wheelMinDays, _wheelMaxDays) - _wheelMinDays;
    final target = index * _itemWidth;
    _scrollingFromExternal = true;
    if (animate) {
      await _controller.animateTo(
        target,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
    } else {
      _controller.jumpTo(target);
    }
    _scrollingFromExternal = false;
    if (mounted) setState(() {});
  }

  Future<void> _snapToNearest() async {
    if (!_controller.hasClients || _snapping) return;
    final index = (_controller.offset / _itemWidth).round().clamp(0, _wheelMaxDays - _wheelMinDays);
    _snapping = true;
    await _controller.animateTo(
      index * _itemWidth,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
    _snapping = false;
    if (!mounted) return;
    final days = index + _wheelMinDays;
    if (days != _selectedDays) {
      setState(() => _selectedDays = days);
      widget.onChanged(days);
    }
  }

  double _itemCenterXContent(int index, double sidePadding) {
    return sidePadding + index * _itemWidth + _itemWidth / 2;
  }

  double _viewportCenterContent(double viewportWidth) {
    if (!_controller.hasClients) {
      final index = _selectedDays - _wheelMinDays;
      final sidePadding = (viewportWidth - _itemWidth) / 2;
      return _itemCenterXContent(index, sidePadding);
    }
    return _controller.offset + viewportWidth / 2;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final viewportWidth = constraints.maxWidth;
        final sidePadding = (viewportWidth - _itemWidth) / 2;
        final centerXContent = _viewportCenterContent(viewportWidth);

        return SizedBox(
          height: _wheelHeight,
          child: Stack(
            alignment: Alignment.center,
            children: [
              NotificationListener<ScrollEndNotification>(
                onNotification: (_) {
                  _snapToNearest();
                  return false;
                },
                child: ListView.builder(
                  controller: _controller,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: sidePadding),
                  itemCount: _wheelMaxDays - _wheelMinDays + 1,
                  itemBuilder: (context, index) {
                    final days = index + _wheelMinDays;
                    final itemCenter = _itemCenterXContent(index, sidePadding);
                    final distance = (itemCenter - centerXContent).abs() / _itemWidth;
                    final opacity = (1.0 - distance * 0.38).clamp(0.18, 1.0);
                    final scale = (1.0 - distance * 0.18).clamp(0.72, 1.0);
                    final isCenter = distance < 0.45;
                    final fontSize = isCenter ? 30.0 : 20.0;

                    return SizedBox(
                      width: _itemWidth,
                      child: Center(
                        child: Opacity(
                          opacity: opacity,
                          child: Transform.scale(
                            scale: scale,
                            child: SizedBox(
                              width: _itemWidth - 4,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  '$days',
                                  maxLines: 1,
                                  softWrap: false,
                                  style: AppStyle.style(
                                    fontSize,
                                    fontWeight: isCenter ? FontWeight.w800 : FontWeight.w500,
                                    color: AppColors.black,
                                    height: 1.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              IgnorePointer(
                child: Row(
                  children: [
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.backgroundColor,
                              AppColors.backgroundColor.withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: _highlightWidth),
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.backgroundColor.withValues(alpha: 0),
                              AppColors.backgroundColor,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IgnorePointer(
                child: Container(
                  width: _highlightWidth,
                  height: _wheelHeight - 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.brandColor1.withValues(alpha: 0.35)),
                    color: AppColors.brandColor.withValues(alpha: 0.35),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
