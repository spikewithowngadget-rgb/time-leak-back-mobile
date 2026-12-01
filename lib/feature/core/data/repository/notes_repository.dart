import 'dart:io';

import 'package:dio/dio.dart';
import 'package:time_leak_flutter/feature/core/data/model/note_model.dart';

/// Репозиторий заметок API: CRUD + share, title audio, shared notes.
class NotesRepository {
  final Dio _dio;

  NotesRepository(this._dio);

  static const String _path = '/api/v1/auth/notes';

  /// GET /api/v1/auth/notes — старый список заметок.
  Future<NotesListResponse> getNotes() async {
    final response = await _dio.get(_path);
    return NotesListResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /api/v1/auth/notes?from=&to=&fields=meta&page=&limit=
  Future<NotesMetadataResponse> getNotesMetadata({
    required String from,
    required String to,
    int page = 1,
    int limit = 100,
  }) async {
    final response = await _dio.get(
      _path,
      queryParameters: {
        'from': from,
        'to': to,
        'fields': 'meta',
        'page': page,
        'limit': limit,
      },
    );
    return NotesMetadataResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Загрузить все страницы метаданных за диапазон.
  Future<List<NoteMetadataModel>> getAllMetadata({
    required String from,
    required String to,
  }) async {
    final byId = <String, NoteMetadataModel>{};
    var page = 1;

    while (true) {
      final response = await getNotesMetadata(from: from, to: to, page: page);
      for (final item in response.data) {
        byId[item.id] = item;
      }
      if (!response.hasMore) break;
      page++;
    }

    return byId.values.toList();
  }

  /// GET /api/v1/auth/notes/by-date?date=
  Future<NotesByDateResponse> getNotesByDate(String date) async {
    final response = await _dio.get(
      '$_path/by-date',
      queryParameters: {'date': date},
    );
    return NotesByDateResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /api/v1/auth/notes/{id}
  Future<NoteModel> getNoteById(String id) async {
    final response = await _dio.get('$_path/$id');
    return NoteModel.fromJson(response.data as Map<String, dynamic>);
  }

  /// POST /api/v1/auth/notes — создать заметку.
  Future<NoteModel> createNote({
    required String noteType,
    String? noteDate,
    String? title,
    String? lifecycle,
    String? recurrenceRule,
    List<String>? filePaths,
    String? titleAudioPath,
  }) async {
    final formData = FormData();
    formData.fields.add(MapEntry('note_type', noteType));
    if (noteDate != null) {
      formData.fields.add(MapEntry('note_date', noteDate));
    }
    if (title != null) {
      formData.fields.add(MapEntry('title', title));
    }
    if (lifecycle != null) {
      formData.fields.add(MapEntry('lifecycle', lifecycle));
    }
    if (recurrenceRule != null) {
      formData.fields.add(MapEntry('recurrence_rule', recurrenceRule));
    }
    if (filePaths != null && filePaths.isNotEmpty) {
      for (final path in filePaths.take(5)) {
        formData.files.add(MapEntry('files', await MultipartFile.fromFile(path)));
      }
    }
    if (titleAudioPath != null) {
      formData.files.add(MapEntry('title_audio', await MultipartFile.fromFile(titleAudioPath)));
    }
    final response = await _dio.post(
      _path,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
        headers: {'Accept': 'application/json'},
      ),
    );
    return NoteModel.fromJson(response.data as Map<String, dynamic>);
  }

  /// PUT /api/v1/auth/notes/{id} — обновить заметку.
  Future<NoteModel> updateNote({
    required String id,
    String? noteType,
    String? noteDate,
    String? title,
    String? lifecycle,
    String? recurrenceRule,
    List<String>? filePaths,
    String? titleAudioPath,
  }) async {
    final formData = FormData();
    if (noteType != null) formData.fields.add(MapEntry('note_type', noteType));
    if (noteDate != null) formData.fields.add(MapEntry('note_date', noteDate));
    if (title != null) formData.fields.add(MapEntry('title', title));
    if (lifecycle != null) formData.fields.add(MapEntry('lifecycle', lifecycle));
    if (recurrenceRule != null) formData.fields.add(MapEntry('recurrence_rule', recurrenceRule));
    if (filePaths != null && filePaths.isNotEmpty) {
      for (final path in filePaths.take(5)) {
        formData.files.add(MapEntry('files', await MultipartFile.fromFile(path)));
      }
    }
    if (titleAudioPath != null) {
      formData.files.add(MapEntry('title_audio', await MultipartFile.fromFile(titleAudioPath)));
    }
    final response = await _dio.put(
      '$_path/$id',
      data: formData.fields.isNotEmpty || formData.files.isNotEmpty ? formData : null,
      options: Options(
        contentType: 'multipart/form-data',
        headers: {'Accept': 'application/json'},
      ),
    );
    return NoteModel.fromJson(response.data as Map<String, dynamic>);
  }

  /// DELETE /api/v1/auth/notes/{id}
  Future<void> deleteNote(String id) async {
    await _dio.delete('$_path/$id');
  }

  /// DELETE /api/v1/auth/notes/{id}/title-audio
  Future<NoteModel> deleteTitleAudio(String id) async {
    final response = await _dio.delete('$_path/$id/title-audio');
    return NoteModel.fromJson(response.data as Map<String, dynamic>);
  }

  /// POST /api/v1/auth/notes/{id}/share
  Future<ShareResponse> shareNote(String id, {int? expiresIn}) async {
    final response = await _dio.post(
      '$_path/$id/share',
      data: expiresIn != null ? {'expires_in': expiresIn} : null,
    );
    return ShareResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /api/v1/notes/shared/{token} — публичный, без авторизации.
  Future<SharedNoteModel> getSharedNote(String token) async {
    final response = await _dio.get('/api/v1/notes/shared/$token');
    return SharedNoteModel.fromJson(response.data as Map<String, dynamic>);
  }

  /// Скачать файл по URL и сохранить по пути [savePath].
  Future<void> downloadToPath(String url, String savePath) async {
    final response = await _dio.get<List<int>>(
      url,
      options: Options(responseType: ResponseType.bytes),
    );
    final data = response.data;
    if (data == null || data.isEmpty) return;
    await File(savePath).writeAsBytes(data);
  }
}
