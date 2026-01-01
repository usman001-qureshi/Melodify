class Track {
  final String id;
  final String name;
  final String artistName;
  final String albumName;
  final String thumbnailUrl;
  final String audioUrl;
  final int duration; // in seconds
  final String releaseDate;

  Track({
    required this.id,
    required this.name,
    required this.artistName,
    required this.albumName,
    required this.thumbnailUrl,
    required this.audioUrl,
    required this.duration,
    required this.releaseDate,
  });

  // Factory method to create Track from JSON
  factory Track.fromJson(Map<String, dynamic> json) {
    return Track(
      id: json['id'].toString(),
      name: json['name'] ?? 'Unknown',
      artistName: json['artist_name'] ?? 'Unknown Artist',
      albumName: json['album_name'] ?? 'Unknown Album',
      thumbnailUrl: json['album_image'] ?? '',
      audioUrl: json['audio'] ?? '',
      duration: json['duration'] ?? 0,
      releaseDate: json['releasedate'] ?? '',
    );
  }

  // Convert Track to JSON (useful for caching)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'artist_name': artistName,
      'album_name': albumName,
      'album_image': thumbnailUrl,
      'audio': audioUrl,
      'duration': duration,
      'releasedate': releaseDate,
    };
  }

  // Helper method to format duration
  String getFormattedDuration() {
    int minutes = duration ~/ 60;
    int seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}