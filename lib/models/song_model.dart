class SongModel {
  final int id;
  final String title;
  final String artist;
  final String preview;
  final String cover;

  SongModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.preview,
    required this.cover,
  });

  factory SongModel.fromJson(Map<String, dynamic> json) {
    return SongModel(
      id: json['trackId'] as int? ?? 0,
      title: json['trackName'] as String? ?? 'Unknown Title',
      artist: json['artistName'] as String? ?? 'Unknown Artist',
      preview: json['previewUrl'] as String? ?? '',
      cover: json['artworkUrl100'] as String? ?? '',
    );
  }
}
