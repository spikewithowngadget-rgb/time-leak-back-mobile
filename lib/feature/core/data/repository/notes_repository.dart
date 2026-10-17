import 'dart:io';

import 'package:dio/dio.dart';
import 'package:time_leak_flutter/feature/core/data/model/note_model.dart';

/// Репозиторий заметок API: CRUD + новые методы диапазона, дня и отдельной заметки.
class NotesRepository {
  final Dio _dio;

  NotesRepository(this._dio);

  static const String _path = '/api/v1/auth/notes';

  /// GET /api/v1/auth/notes — старый список заметок (без фильтров, для обратной совместимости).
  Future<NotesListResponse> getNotes() async {
    final response = await _dio.get(_path);
    return NotesListResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /api/v1/auth/notes?from=&to=&fields=meta&page=&limit= — метаданные за диапазон.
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

  /// Загрузить все страницы метаданных за диапазон (пагинация).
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

  /// GET /api/v1/auth/notes/by-date?date= — полные заметки за один день.
  Future<NotesByDateResponse> getNotesByDate(String date) async {
    final response = await _dio.get(
      '$_path/by-date',
      queryParameters: {'date': date},
    );
    return NotesByDateResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /api/v1/auth/notes/{id} — одна заметка по UUID.
  Future<NoteModel> getNoteById(String id) async {
    final response = await _dio.get('$_path/$id');
    return NoteModel.fromJson(response.data as Map<String, dynamic>);
  }

  /// POST /api/v1/auth/notes — создать заметку (note_type + note_date обязательны, files до 5 шт.).
  Future<NoteModel> createNote({
    required String noteType,
    String? noteDate,
    List<String>? filePaths,
  }) async {
    final formData = FormData();
    formData.fields.add(MapEntry('note_type', noteType));
    if (noteDate != null) {
      formData.fields.add(MapEntry('note_date', noteDate));
    }
    if (filePaths != null && filePaths.isNotEmpty) {
      for (final path in filePaths.take(5)) {
        formData.files.add(MapEntry('files', await MultipartFile.fromFile(path)));
      }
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

  /// PUT /api/v1/auth/notes/{id} — обновить заметку (note_type, note_date и/или files).
  Future<NoteModel> updateNote({
    required String id,
    String? noteType,
    String? noteDate,
    List<String>? filePaths,
  }) async {
    final formData = FormData();
    if (noteType != null) formData.fields.add(MapEntry('note_type', noteType));
    if (noteDate != null) formData.fields.add(MapEntry('note_date', noteDate));
    if (filePaths != null && filePaths.isNotEmpty) {
      for (final path in filePaths.take(5)) {
        formData.files.add(MapEntry('files', await MultipartFile.fromFile(path)));
      }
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

  /// DELETE /api/v1/auth/notes/{id} — удалить заметку.
  Future<void> deleteNote(String id) async {
    await _dio.delete('$_path/$id');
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
