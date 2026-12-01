/// Модель полной заметки с API (GET/POST/PUT ответы).
class NoteModel {
  final String id;
  final String userId;
  final String noteType;
  final List<String> noteFiles;
  final String? noteDate;
  final String? noteDateSource;
  final int fileCount;
  final String fileType;
  final DateTime createdAt;
  final String? title;
  final String? titleAudioUrl;
  final String lifecycle;
  final String? recurrenceRule;
  final bool isCompleted;
  final List<String> occurrences;

  NoteModel({
    required this.id,
    required this.userId,
    required this.noteType,
    required this.noteFiles,
    this.noteDate,
    this.noteDateSource,
    this.fileCount = 0,
    this.fileType = '',
    required this.createdAt,
    this.title,
    this.titleAudioUrl,
    this.lifecycle = 'one_time',
    this.recurrenceRule,
    this.isCompleted = false,
    this.occurrences = const [],
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    final files = json['note_files'];
    final occ = json['occurrences'];
    return NoteModel(
      id: json['id'] as String,
      userId: json['userId'] as String? ?? '',
      noteType: json['note_type'] as String,
      noteFiles: files != null
          ? List<String>.from((files as List).map((e) => e.toString()))
          : [],
      noteDate: json['note_date'] as String?,
      noteDateSource: json['note_date_source'] as String?,
      fileCount: (json['file_count'] as num?)?.toInt() ?? 0,
      fileType: json['file_type'] as String? ?? '',
      createdAt: _parseCreatedAt(json['createdAt']),
      title: json['title'] as String?,
      titleAudioUrl: json['title_audio_url'] as String?,
      lifecycle: json['lifecycle'] as String? ?? 'one_time',
      recurrenceRule: json['recurrence_rule'] as String?,
      isCompleted: json['is_completed'] as bool? ?? false,
      occurrences: occ != null
          ? List<String>.from((occ as List).map((e) => e.toString()))
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'note_type': noteType,
        'note_files': noteFiles,
        if (noteDate != null) 'note_date': noteDate,
        if (noteDateSource != null) 'note_date_source': noteDateSource,
        'file_count': fileCount,
        'file_type': fileType,
        'createdAt': createdAt.toIso8601String(),
        if (title != null) 'title': title,
        if (titleAudioUrl != null) 'title_audio_url': titleAudioUrl,
        'lifecycle': lifecycle,
        if (recurrenceRule != null) 'recurrence_rule': recurrenceRule,
        'is_completed': isCompleted,
        'occurrences': occurrences,
      };

  /// `note_date` как день; null — сервер даты не прислал.
  DateTime? get noteDay => parseNoteDay(noteDate);

  /// Календарная дата заметки как DateTime (из note_date или createdAt).
  DateTime get calendarDate => noteDay ?? _localDay(createdAt);
}

/// Метаданные заметки (ответ fields=meta) — без note_files и userId.
class NoteMetadataModel {
  final String id;
  final String noteType;
  final String? noteDate;
  final String? noteDateSource;
  final int fileCount;
  final String fileType;
  final DateTime createdAt;
  final String? title;
  final String lifecycle;

  /// Правило повторения, если сервер отдаёт его в `fields=meta`
  /// (по контракту не обязан — тогда null).
  final String? recurrenceRule;
  final bool isCompleted;
  final List<String> occurrences;

  NoteMetadataModel({
    required this.id,
    required this.noteType,
    this.noteDate,
    this.noteDateSource,
    this.fileCount = 0,
    this.fileType = '',
    required this.createdAt,
    this.title,
    this.lifecycle = 'one_time',
    this.recurrenceRule,
    this.isCompleted = false,
    this.occurrences = const [],
  });

  factory NoteMetadataModel.fromJson(Map<String, dynamic> json) {
    final occ = json['occurrences'];
    return NoteMetadataModel(
      id: json['id'] as String,
      noteType: json['note_type'] as String,
      noteDate: json['note_date'] as String?,
      noteDateSource: json['note_date_source'] as String?,
      fileCount: (json['file_count'] as num?)?.toInt() ?? 0,
      fileType: json['file_type'] as String? ?? '',
      createdAt: _parseCreatedAt(json['createdAt']),
      title: json['title'] as String?,
      lifecycle: json['lifecycle'] as String? ?? 'one_time',
      recurrenceRule: _nonEmpty(json['recurrence_rule']),
      isCompleted: json['is_completed'] as bool? ?? false,
      occurrences: occ != null
          ? List<String>.from((occ as List).map((e) => e.toString()))
          : [],
    );
  }

  /// `note_date` как день; null — сервер даты не прислал.
  DateTime? get noteDay => parseNoteDay(noteDate);

  DateTime get calendarDate => noteDay ?? _localDay(createdAt);

  /// Даты повторов с сервера; нераспознанные строки пропускаются.
  List<DateTime> get occurrenceDays => occurrences.map(parseNoteDay).whereType<DateTime>().toList();
}

/// Модель расшаренной заметки (GET /api/v1/notes/shared/{token}).
class SharedNoteModel {
  final String id;
  final String? title;
  final String noteType;
  final String? noteDate;
  final List<String> noteFiles;
  final List<int> fileSizes;
  final String? titleAudioUrl;
  final String lifecycle;
  final String? recurrenceRule;
  final bool isCompleted;
  final String sharedBy;
  final String expiresAt;

  SharedNoteModel({
    required this.id,
    this.title,
    required this.noteType,
    this.noteDate,
    this.noteFiles = const [],
    this.fileSizes = const [],
    this.titleAudioUrl,
    this.lifecycle = 'one_time',
    this.recurrenceRule,
    this.isCompleted = false,
    required this.sharedBy,
    required this.expiresAt,
  });

  factory SharedNoteModel.fromJson(Map<String, dynamic> json) {
    final files = json['note_files'];
    final sizes = json['file_sizes'];
    return SharedNoteModel(
      id: json['id'] as String,
      title: json['title'] as String?,
      noteType: json['note_type'] as String,
      noteDate: json['note_date'] as String?,
      noteFiles: files != null
          ? List<String>.from((files as List).map((e) => e.toString()))
          : [],
      fileSizes: sizes != null
          ? List<int>.from((sizes as List).map((e) => (e as num).toInt()))
          : [],
      titleAudioUrl: json['title_audio_url'] as String?,
      lifecycle: json['lifecycle'] as String? ?? 'one_time',
      recurrenceRule: json['recurrence_rule'] as String?,
      isCompleted: json['is_completed'] as bool? ?? false,
      sharedBy: json['shared_by'] as String? ?? '',
      expiresAt: json['expires_at'] as String? ?? '',
    );
  }
}

/// Ответ POST /api/v1/auth/notes/{id}/share.
class ShareResponse {
  final String shareUrl;
  final String shareToken;
  final String expiresAt;

  ShareResponse({
    required this.shareUrl,
    required this.shareToken,
    required this.expiresAt,
  });

  factory ShareResponse.fromJson(Map<String, dynamic> json) {
    return ShareResponse(
      shareUrl: json['share_url'] as String,
      shareToken: json['share_token'] as String,
      expiresAt: json['expires_at'] as String,
    );
  }
}

/// Ответ GET /api/v1/auth/notes — старый формат (без пагинации).
class NotesListResponse {
  final List<NoteModel> data;
  final int total;

  NotesListResponse({required this.data, required this.total});

  factory NotesListResponse.fromJson(Map<String, dynamic> json) {
    final list = json['data'] as List<dynamic>?;
    return NotesListResponse(
      data: list != null
          ? list.map((e) => NoteModel.fromJson(e as Map<String, dynamic>)).toList()
          : [],
      total: json['total'] as int? ?? 0,
    );
  }
}

/// Ответ GET /api/v1/auth/notes?from=&to=&fields=meta — метаданные с пагинацией.
class NotesMetadataResponse {
  final List<NoteMetadataModel> data;
  final int total;
  final int page;
  final int limit;
  final bool hasMore;

  NotesMetadataResponse({
    required this.data,
    required this.total,
    required this.page,
    required this.limit,
    required this.hasMore,
  });

  factory NotesMetadataResponse.fromJson(Map<String, dynamic> json) {
    final list = json['data'] as List<dynamic>?;
    return NotesMetadataResponse(
      // Битый элемент не должен обрывать всю синхронизацию: он просто
      // пропускается (а удалять локально его не дадут — см. синхронизацию).
      data: [
        for (final e in list ?? const [])
          if (_tryParse(() => NoteMetadataModel.fromJson(e as Map<String, dynamic>)) case final model?) model,
      ],
      total: json['total'] as int? ?? 0,
      page: json['page'] as int? ?? 1,
      limit: json['limit'] as int? ?? 100,
      hasMore: json['has_more'] as bool? ?? false,
    );
  }
}

/// Ответ GET /api/v1/auth/notes/by-date — полные заметки за день.
class NotesByDateResponse {
  final List<NoteModel> data;
  final int total;

  NotesByDateResponse({required this.data, required this.total});

  factory NotesByDateResponse.fromJson(Map<String, dynamic> json) {
    final list = json['data'] as List<dynamic>?;
    return NotesByDateResponse(
      data: list != null
          ? list.map((e) => NoteModel.fromJson(e as Map<String, dynamic>)).toList()
          : [],
      total: json['total'] as int? ?? 0,
    );
  }
}

T? _tryParse<T>(T Function() parse) {
  try {
    return parse();
  } catch (_) {
    return null;
  }
}

String? _nonEmpty(Object? value) {
  final s = value?.toString().trim() ?? '';
  return s.isEmpty ? null : s;
}

DateTime _parseCreatedAt(Object? value) => DateTime.tryParse(value?.toString() ?? '') ?? DateTime.now();

DateTime _localDay(DateTime dt) {
  final local = dt.toLocal();
  return DateTime(local.year, local.month, local.day);
}

final _noteDayPattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})');

/// День из строки даты API. Берётся дата так, как она записана
/// (`2027-01-23T00:00:00+05:00` → 23 января), без перевода в часовой пояс
/// телефона: иначе заметка уехала бы на соседний день.
DateTime? parseNoteDay(String? value) {
  if (value == null) return null;
  final match = _noteDayPattern.firstMatch(value.trim());
  if (match == null) return null;
  return DateTime(int.parse(match[1]!), int.parse(match[2]!), int.parse(match[3]!));
}

/// Форматирует DateTime в строку YYYY-MM-DD для API (note_date, from, to).
String formatNoteDate(DateTime date) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}
