class Song {
  final int id;
  final String title;
  final String coverImage;
  final String audioFile;
  final String artistName;
  int likes;
  int dislikes;
  bool isLikedByUser;

  Song({
    required this.id,
    required this.title,
    required this.coverImage,
    required this.audioFile,
    required this.artistName,
    this.likes = 0,
    this.dislikes = 0,
    this.isLikedByUser = false,
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      id: json['id'],
      title: json['title'],
      coverImage: json['cover_image'] ?? '',
      audioFile: json['audio_file'] ?? '',
      artistName: json['artist_name'] ?? '',
      likes: json['likes'] ?? 0,
      dislikes: json['dislikes'] ?? 0,
      isLikedByUser: json['is_liked_by_user'] ?? false,
    );
  }
}