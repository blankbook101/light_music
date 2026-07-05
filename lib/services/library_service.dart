import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:just_audio/just_audio.dart';
import '../models/track.dart';

/// Owns the local music library: importing files, copying them into
/// app-private storage (so they persist even if the original file moves),
/// probing duration, and saving/restoring the library across app launches.
class LibraryService extends ChangeNotifier {
  static const _prefsKey = 'light_music_library_v1';

  final List<Track> _tracks = [];
  List<Track> get tracks => List.unmodifiable(_tracks);

  bool _loaded = false;
  bool get isLoaded => _loaded;

  LibraryService() {
    _restore();
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        _tracks
          ..clear()
          ..addAll(Track.decodeList(raw));
      } catch (_) {
        // Corrupt cache — start fresh rather than crash.
      }
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, Track.encodeList(_tracks));
  }

  /// Opens the system file picker restricted to audio files, copies each
  /// selected file into the app's own document storage, and adds it to
  /// the library. Duration is probed asynchronously after the file is added
  /// so the UI can show tracks immediately without waiting.
  Future<void> importTracks() async {
    final result = await FilePicker.pickFiles(
      type: FileType.audio,
      allowMultiple: true,
    );
    if (result == null) return;

    final docsDir = await getApplicationDocumentsDirectory();
    final musicDir = Directory('${docsDir.path}/light_music_library');
    if (!await musicDir.exists()) {
      await musicDir.create(recursive: true);
    }

    for (final file in result.files) {
      if (file.path == null) continue;
      final sourceFile = File(file.path!);
      final ext = (file.extension ?? '').toLowerCase();
      final id = '${DateTime.now().microsecondsSinceEpoch}_${file.name}';
      final destPath = '${musicDir.path}/$id';

      try {
        await sourceFile.copy(destPath);
      } catch (_) {
        continue; // Skip files that couldn't be copied.
      }

      final title = file.name.contains('.')
          ? file.name.substring(0, file.name.lastIndexOf('.'))
          : file.name;

      final track = Track(
        id: id,
        title: title,
        filePath: destPath,
        extension: ext,
      );
      _tracks.add(track);
      notifyListeners();

      _loadDuration(track);
    }

    await _persist();
  }

  Future<void> _loadDuration(Track track) async {
    final player = AudioPlayer();
    try {
      final duration = await player.setFilePath(track.filePath);
      if (duration != null) {
        final index = _tracks.indexWhere((t) => t.id == track.id);
        if (index != -1) {
          _tracks[index] = _tracks[index].copyWith(durationMs: duration.inMilliseconds);
          notifyListeners();
          await _persist();
        }
      }
    } catch (_) {
      // Some formats may fail to probe metadata; duration stays null.
    } finally {
      await player.dispose();
    }
  }
}
