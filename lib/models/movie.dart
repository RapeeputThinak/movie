class Movie {
  final String name;
  final String image;

  Movie({
    required this.name,
    required this.image,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      name: json['name'] ?? '',
      image: json['image']?['medium'] ?? '',
    );
  }
}
