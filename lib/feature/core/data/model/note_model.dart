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
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    final files = json['note_files'];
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
      createdAt: DateTime.parse(json['createdAt'] as String),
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
      };

  /// Календарная дата заметки как DateTime (из note_date или createdAt).
  DateTime get calendarDate {
    if (noteDate != null && noteDate!.isNotEmpty) {
      return DateTime.parse(noteDate!);
    }
    return DateTime(createdAt.year, createdAt.month, createdAt.day);
  }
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

  NoteMetadataModel({
    required this.id,
    required this.noteType,
    this.noteDate,
    this.noteDateSource,
    this.fileCount = 0,
    this.fileType = '',
    required this.createdAt,
  });

  factory NoteMetadataModel.fromJson(Map<String, dynamic> json) {
    return NoteMetadataModel(
      id: json['id'] as String,
      noteType: json['note_type'] as String,
      noteDate: json['note_date'] as String?,
      noteDateSource: json['note_date_source'] as String?,
      fileCount: (json['file_count'] as num?)?.toInt() ?? 0,
      fileType: json['file_type'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  DateTime get calendarDate {
    if (noteDate != null && noteDate!.isNotEmpty) {
      return DateTime.parse(noteDate!);
    }
    return DateTime(createdAt.year, createdAt.month, createdAt.day);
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
      data: list != null
          ? list.map((e) => NoteMetadataModel.fromJson(e as Map<String, dynamic>)).toList()
          : [],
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

/// Форматирует DateTime в строку YYYY-MM-DD для API (note_date, from, to).
String formatNoteDate(DateTime date) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}
