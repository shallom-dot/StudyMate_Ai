import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:studymate_ai/features/dashboard/Library/models/recent_notes_model.dart';

final recentNotesProvider =
    NotifierProvider<RecentNotesNotifier, List<RecentNoteModel>>(
  RecentNotesNotifier.new,
);

class RecentNotesNotifier extends Notifier<List<RecentNoteModel>> {
  static const _maxNotes = 10;
  bool _loaded = false;
  Future<void>? _loadFuture;

  @override
  List<RecentNoteModel> build() => const [];

  Future<void> load() {
    if (_loaded) return Future<void>.value();
    return _loadFuture ??= _loadFromDisk();
  }

  Future<void> _loadFromDisk() async {
    try {
      if (kIsWeb) {
        _loaded = true;
        return;
      }

      final metadataFile = await _metadataFile();
      if (!await metadataFile.exists()) {
        _loaded = true;
        return;
      }

      final decoded = jsonDecode(await metadataFile.readAsString()) as List;
      final notes = <RecentNoteModel>[];
      for (final value in decoded) {
        final item = Map<String, dynamic>.from(value as Map);
        final path = item['path'] as String;
        if (!await File(path).exists()) continue;

        final name = item['name'] as String;
        final size = item['size'] as int;
        notes.add(
          RecentNoteModel(
            file: PlatformFile(name: name, size: size, path: path),
            uploadedAt: DateTime.parse(item['uploadedAt'] as String),
          ),
        );
      }
      state = notes.take(_maxNotes).toList();
      _loaded = true;
    } catch (error) {
      debugPrint('Could not load saved notes: $error');
      _loaded = false;
    } finally {
      _loadFuture = null;
    }
  }

  Future<void> addUploadedFile(PlatformFile file) async {
    await load();

    final previous = state.where((note) => note.file.name == file.name).toList();
    final storedFile = kIsWeb ? file : await _saveFile(file);
    final note = RecentNoteModel(
      file: storedFile,
      uploadedAt: DateTime.now(),
    );
    final updatedNotes = [
      note,
      ...state.where((existing) => existing.file.name != file.name),
    ].take(_maxNotes).toList();
    final retainedPaths = updatedNotes.map((item) => item.file.path).toSet();
    final expiredNotes = state.where(
      (existing) => !retainedPaths.contains(existing.file.path),
    );

    if (!kIsWeb) await _writeMetadata(updatedNotes);
    state = updatedNotes;

    for (final oldNote in [...previous, ...expiredNotes]) {
      final oldPath = oldNote.file.path;
      if (!kIsWeb && oldPath != null && oldPath != storedFile.path) {
        final oldFile = File(oldPath);
        if (await oldFile.exists()) await oldFile.delete();
      }
    }
  }

  Future<PlatformFile> loadFile(RecentNoteModel note) async {
    if (note.file.bytes != null) return note.file;
    final path = note.file.path;
    if (path == null) {
      throw StateError('This note file is no longer available. Upload it again.');
    }

    final bytes = await File(path).readAsBytes();
    return PlatformFile(
      name: note.file.name,
      size: bytes.length,
      path: path,
      bytes: bytes,
    );
  }

  Future<PlatformFile> _saveFile(PlatformFile file) async {
    final bytes = file.bytes;
    if (bytes == null) {
      throw StateError('Could not save this note. Please select it again.');
    }

    final directory = await getApplicationDocumentsDirectory();
    final notesDirectory = Directory('${directory.path}${Platform.pathSeparator}studymate_notes');
    await notesDirectory.create(recursive: true);

    final safeName = file.name.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    final destination = File(
      '${notesDirectory.path}${Platform.pathSeparator}${DateTime.now().microsecondsSinceEpoch}_$safeName',
    );
    await destination.writeAsBytes(bytes, flush: true);

    return PlatformFile(
      name: file.name,
      size: file.size,
      path: destination.path,
    );
  }

  Future<void> _writeMetadata(List<RecentNoteModel> notes) async {
    final metadataFile = await _metadataFile();
    final data = notes
        .map((note) => {
              'name': note.file.name,
              'size': note.file.size,
              'path': note.file.path,
              'uploadedAt': note.uploadedAt.toIso8601String(),
            })
        .toList();
    await metadataFile.writeAsString(jsonEncode(data), flush: true);
  }

  Future<File> _metadataFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}${Platform.pathSeparator}studymate_recent_notes.json');
  }
}
