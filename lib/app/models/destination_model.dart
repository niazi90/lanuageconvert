class Destination {
  final String id;
  final String name;
  final String description;
  final String image;
  final double price;
  final double rating;
  final int reviewCount;
  final String duration;
  final String category;
  final List<String> highlights;
  bool isFavorite;
  
  Destination({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.duration,
    required this.category,
    required this.highlights,
    this.isFavorite = false,
  });
}