import 'dart:io';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdfx/pdfx.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';

/// Картинки для уведомлений о напоминаниях: превью самой заметки, чтобы
/// уведомление выделялось среди остальных.
///
/// Фото — уменьшенная копия, PDF — первая страница, у видео, аудио и прочих
/// документов (и у файлов, ещё не скачанных с сервера) — плитка со значком
/// типа в цветах TimeLeak. Готовые PNG кэшируются в папке приложения по
/// заметке и пути к файлу, так что пересчёт при каждом возврате в приложение
/// дешёвый.
class ReminderThumbnails {
  static const int _size = 256;
  static const Color _brandOrange = Color(0xFFF8AD3D);

  Directory? _dir;

  Future<Directory> _thumbDir() async {
    final cached = _dir;
    if (cached != null) return cached;
    final support = await getApplicationSupportDirectory();
    final dir = Directory(p.join(support.path, 'notification_thumbs'));
    if (!await dir.exists()) await dir.create(recursive: true);
    return _dir = dir;
  }

  /// Путь к PNG-превью заметки или null, если превью сделать не удалось.
  Future<String?> thumbnailFor(CalendarEntryModel entry) async {
    try {
      final dir = await _thumbDir();
      final key = sha1.convert('${entry.id}|${entry.type}|${entry.localPath}'.codeUnits).toString().substring(0, 16);
      final file = File(p.join(dir.path, '${entry.id}_$key.png'));
      if (await file.exists()) return file.path;

      final bytes = await _render(entry);
      if (bytes == null) return null;
      await file.writeAsBytes(bytes, flush: true);
      return file.path;
    } catch (e, st) {
      debugPrint('ReminderThumbnails: ${entry.id}: $e\n$st');
      return null;
    }
  }

  /// Удалить превью, которые больше не нужны ни одному уведомлению.
  Future<void> removeAllExcept(Set<String> keep) async {
    try {
      final dir = await _thumbDir();
      await for (final f in dir.list()) {
        if (f is File && !keep.contains(f.path)) await f.delete();
      }
    } catch (e) {
      debugPrint('ReminderThumbnails cleanup: $e');
    }
  }

  Future<Uint8List?> _render(CalendarEntryModel entry) async {
    final file = entry.isFileDownloaded ? File(entry.localPath) : null;
    final hasFile = file != null && await file.exists();
    final ext = entry.extension.toLowerCase();

    if (hasFile && entry.type == 'image') {
      final image = await _decodeImage(await file.readAsBytes());
      if (image != null) return _toPng(image);
    }
    if (hasFile && _isDoc(entry.type) && ext == 'pdf') {
      final page = await _renderPdfFirstPage(file.path);
      if (page != null) return page;
    }
    if (hasFile && _isDoc(entry.type) && const {'jpg', 'jpeg', 'png', 'webp', 'heic', 'gif'}.contains(ext)) {
      final image = await _decodeImage(await file.readAsBytes());
      if (image != null) return _toPng(image);
    }
    return _iconTile(_iconFor(entry.type));
  }

  static bool _isDoc(String type) => type == 'doc' || type == 'document';

  static IconData _iconFor(String type) => switch (type) {
    'image' => Icons.photo_rounded,
    'video' => Icons.play_circle_fill_rounded,
    'audio' => Icons.mic_rounded,
    _ => Icons.description_rounded,
  };

  Future<ui.Image?> _decodeImage(Uint8List bytes) async {
    try {
      final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
      final descriptor = await ui.ImageDescriptor.encoded(buffer);
      // Уменьшаем по меньшей стороне до _size: квадратная обрезка будет на стороне системы.
      final scale = _size / (descriptor.width < descriptor.height ? descriptor.width : descriptor.height);
      final codec = await descriptor.instantiateCodec(
        targetWidth: scale < 1 ? (descriptor.width * scale).round() : descriptor.width,
        targetHeight: scale < 1 ? (descriptor.height * scale).round() : descriptor.height,
      );
      final frame = await codec.getNextFrame();
      codec.dispose();
      descriptor.dispose();
      buffer.dispose();
      return frame.image;
    } catch (e) {
      debugPrint('ReminderThumbnails decode: $e');
      return null;
    }
  }

  Future<Uint8List?> _renderPdfFirstPage(String path) async {
    PdfDocument? doc;
    try {
      doc = await PdfDocument.openFile(path);
      final page = await doc.getPage(1);
      try {
        final scale = _size / (page.width < page.height ? page.width : page.height);
        final img = await page.render(
          width: page.width * scale,
          height: page.height * scale,
          format: PdfPageImageFormat.png,
          backgroundColor: '#FFFFFF',
        );
        return img?.bytes;
      } finally {
        await page.close();
      }
    } catch (e) {
      debugPrint('ReminderThumbnails pdf: $e');
      return null;
    } finally {
      await doc?.close();
    }
  }

  /// Оранжевая плитка с белым значком — как иконка приложения.
  Future<Uint8List?> _iconTile(IconData icon) async {
    const size = _size * 1.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.drawRect(const Rect.fromLTWH(0, 0, size, size), Paint()..color = _brandOrange);

    final painter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: size * 0.55,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: Colors.white,
        ),
      ),
    )..layout();
    painter.paint(canvas, Offset((size - painter.width) / 2, (size - painter.height) / 2));
    painter.dispose();

    final image = await recorder.endRecording().toImage(_size, _size);
    return _toPng(image);
  }

  Future<Uint8List?> _toPng(ui.Image image) async {
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data?.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }
}
