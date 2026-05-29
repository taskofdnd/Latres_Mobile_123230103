class TvShowModel {
  final int id;
  final String name;
  final String? imageUrl;
  final String rating;
  final List<String> genres;
  final String summary;

  TvShowModel({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.rating,
    required this.genres,
    required this.summary,
  });

  // Factory untuk memetakan JSON dari API TVMaze
  factory TvShowModel.fromJson(Map<String, dynamic> json) {
    return TvShowModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '-',
      imageUrl: json['image'] != null ? json['image']['medium'] : null,
      rating: json['rating']?['average']?.toString() ?? 'N/A',
      genres: json['genres'] != null ? List<String>.from(json['genres']) : [],
      summary: json['summary'] ?? '',
    );
  }

  // Factory khusus untuk memetakan Map yang disimpan di dalam Hive
  factory TvShowModel.fromHive(Map<dynamic, dynamic> map) {
    return TvShowModel(
      id: map['id'],
      name: map['name'],
      imageUrl: map['image'],
      rating: map['rating'],
      genres: List<String>.from(map['genres'] ?? []),
      summary: map['summary'] ?? '',
    );
  }

  // Mengubah object Model menjadi Map sebelum disimpan ke Hive
  Map<String, dynamic> toHiveMap() {
    return {
      'id': id,
      'name': name,
      'image': imageUrl,
      'rating': rating,
      'genres': genres,
      'summary': summary,
    };
  }
}