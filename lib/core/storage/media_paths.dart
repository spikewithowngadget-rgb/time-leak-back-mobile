import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Пути к медиафайлам.
///
/// На iOS абсолютный путь до папки документов содержит UUID контейнера
/// приложения, и этот UUID меняется при каждой переустановке. Поэтому в базе
/// храним путь относительно папки документов ([toStored]), а абсолютный путь
/// собираем при чтении ([resolve]). Старые абсолютные пути из уже не
/// существующих контейнеров [resolve] перепривязывает к текущей папке.
class MediaPaths {
  MediaPaths._();

  static const String folderName = 'stored_media';

  static String? _documentsPath;

  /// Вызывается один раз в `main()` до `runApp`, чтобы [resolve] был
  /// синхронным и его можно было использовать при маппинге моделей.
  static Future<void> init() async {
    _documentsPath = (await getApplicationDocumentsDirectory()).path;
    final directory = Directory(folder);
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
  }

  /// Для тестов: папка документов без path_provider.
  static Future<void> initForTesting(String documentsPath) async {
    _documentsPath = documentsPath;
    await Directory(folder).create(recursive: true);
  }

  static String get _documents {
    final path = _documentsPath;
    if (path == null) {
      throw StateError('MediaPaths.init() не был вызван до обращения к путям');
    }
    return path;
  }

  static String get folder => p.join(_documents, folderName);

  /// Абсолютный путь для нового файла в постоянном хранилище.
  static String newAbsolutePath(String originalPath) {
    final String fileName = '${DateTime.now().millisecondsSinceEpoch}_${p.basename(originalPath)}';
    return p.join(folder, fileName);
  }

  /// Относительный путь — то, что записываем в базу. Пустая строка означает
  /// «файла нет» и должна остаться пустой.
  static String toStored(String absolutePath) {
    if (absolutePath.isEmpty) return '';
    return p.join(folderName, p.basename(absolutePath));
  }

  /// Абсолютный путь для чтения файла из базы.
  static String resolve(String storedPath) {
    if (storedPath.isEmpty) return storedPath;
    if (p.isRelative(storedPath)) return p.join(_documents, storedPath);
    if (File(storedPath).existsSync()) return storedPath;
    // Абсолютный путь из старого контейнера — берём только имя файла.
    return p.join(folder, p.basename(storedPath));
  }

  /// Валидный m4a состоит минимум из боксов ftyp, moov и mdat. Если запись
  /// оборвалась (например, на устройстве кончилось место), в файле остаётся
  /// только ftyp — 28 байт, и AVPlayerItem на таком файле падает с
  /// «Failed to set playerItem». Такие обрывки отсекаем по размеру.
  static const int minPlayableBytes = 1024;

  /// Файл, который реально можно открыть плеером. `null`, если файла нет или
  /// в нём не может быть звука.
  static File? playableFile(String storedPath) {
    if (storedPath.isEmpty) return null;
    final file = File(resolve(storedPath));
    if (!file.existsSync()) return null;
    if (file.lengthSync() < minPlayableBytes) return null;
    return file;
  }

  /// Проверка только что записанного файла — до того, как путь попадёт в базу.
  static Future<bool> hasPlayableSize(String absolutePath) async {
    final file = File(absolutePath);
    if (!await file.exists()) return false;
    return await file.length() >= minPlayableBytes;
  }
}
