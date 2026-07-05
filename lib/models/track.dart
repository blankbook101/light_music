import 'dart:convert';

const kLosslessExtensions = ['flac', 'wav', 'alac', 'aiff'];

class Track {
  final String id;
  final String title;
  final String filePath;
  final String extension;
  final int? durationMs;

  Track({
    required this.id,
    required this.title,
    required this.filePath,
    required this.extension,
    this.durationMs,
  });

  bool get isLossless => kLosslessExtensions.contains(extension.toLowerCase());

  Track copyWith({int? durationMs}) => Track(
        id: id,
        title: title,
        filePath: filePath,
        extension: extension,
        durationMs: durationMs ?? this.durationMs,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'filePath': filePath,
        'extension': extension,
        'durationMs': durationMs,
      };

  factory Track.fromJson(Map<String, dynamic> json) => Track(
        id: json['id'] as String,
        title: json['title'] as String,
        filePath: json['filePath'] as String,
        extension: json['extension'] as String,
        durationMs: json['durationMs'] as int?,
      );

  static String encodeList(List<Track> tracks) =>
      jsonEncode(tracks.map((t) => t.toJson()).toList());

  static List<Track> decodeList(String raw) {
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((e) => Track.fromJson(e as Map<String, dynamic>)).toList();
  }
}
