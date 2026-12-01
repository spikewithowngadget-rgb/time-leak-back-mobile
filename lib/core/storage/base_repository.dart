import 'dart:io';

import 'package:drift/drift.dart';
import 'package:time_leak_flutter/core/storage/app_database.dart';
import 'package:time_leak_flutter/core/storage/media_paths.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';

class BaseRepository<T extends Table, D> {
  final AppDatabase db;
  final TableInfo<T, D> table;

  BaseRepository(this.db, this.table);
  Stream<List<CalendarEntryModel>> watchEntriesByDate(DateTime targetDate) {
    return watchByDate(targetDate).map((entities) {
      // Конвертируем список системных объектов в наши модели
      return entities.map((e) => CalendarEntryModel.fromEntity(e as CalendarEntry)).toList();
    });
  }

  // 1. Метод для генерации постоянного пути (вызывай его в UI/Cubit)
  Future<String> generateLocalPath(String originalPath) async {
    final directory = Directory(MediaPaths.folder);
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
    return MediaPaths.newAbsolutePath(originalPath);
  }

  /// Копирует файл в постоянное хранилище и только после успешной проверки
  /// пишет запись в базу: иначе в базе остаётся путь на пустой или
  /// недокопированный файл (например, когда на устройстве нет места).
  Future<int> saveFilePermanently({
    required String originalPath,
    required String newPath,
    required Insertable<D> entry, // Ошибка "argument_type_not_assignable" исчезнет здесь
  }) async {
    await copyToStorage(originalPath, newPath);
    return db.into(table).insert(entry);
  }

  Future<void> copyToStorage(String originalPath, String newPath) async {
    final source = File(originalPath);
    final int sourceLength = await source.length();
    final copied = await source.copy(newPath);
    if (await copied.length() != sourceLength) {
      await copied.delete();
      throw FileSystemException('Файл скопирован не полностью', newPath);
    }
  }

  Stream<List<D>> watchByDate(DateTime targetDate) {
    // 1. Создаем временной диапазон для поиска (начало и конец дня)
    final startOfDay = DateTime(targetDate.year, targetDate.month, targetDate.day);
    final endOfDay = startOfDay.add(const Duration(days: 1)).subtract(const Duration(microseconds: 1));

    final query = db.select(table)
      ..where((tbl) {
        // 2. Находим колонку 'date' динамически и приводим к типу Expression
        final dateColumn = (tbl as dynamic).date as Expression<DateTime>;

        // 3. Используем фильтрацию по диапазону
        return dateColumn.isBetweenValues(startOfDay, endOfDay);
      });

    return query.watch();
  }

  Stream<List<D>> watchByRange(DateTime start, DateTime end) {
    final query = db.select(table)
      ..where((tbl) {
        // Находим колонку 'date' динамически
        final dateColumn = (tbl as dynamic).date as Expression<DateTime>;

        // Используем эффективный поиск по диапазону
        return dateColumn.isBetweenValues(start, end);
      });

    return query.watch();
  }
}
