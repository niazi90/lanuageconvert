import 'package:get/get.dart';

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

class DestinationController extends GetxController {
  final RxList<Destination> destinations = <Destination>[].obs;
  final RxList<Destination> filteredDestinations = <Destination>[].obs;
  final RxString selectedCategory = 'all'.obs;
  final RxBool isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadDestinations();
  }
  
  Future<void> loadDestinations() async {
    isLoading.value = true;
    
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));
    
    destinations.value = [
      Destination(
        id: '1',
        name: 'Santorini, Greece',
        description: 'Beautiful island with white buildings and blue domes',
        image: 'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=400&h=300&fit=crop',
        price: 1299,
        rating: 4.8,
        reviewCount: 1243,
        duration: '7 days',
        category: 'beach',
        highlights: ['Sunset Views', 'Volcanic Beaches', 'Local Wineries'],
      ),
      Destination(
        id: '2',
        name: 'Swiss Alps',
        description: 'Majestic mountains perfect for skiing and hiking',
        image: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&h=300&fit=crop',
        price: 1899,
        rating: 4.9,
        reviewCount: 892,
        duration: '5 days',
        category: 'mountain',
        highlights: ['Skiing', 'Hiking Trails', 'Mountain Views'],
      ),
      Destination(
        id: '3',
        name: 'Tokyo, Japan',
        description: 'Vibrant city blending tradition and modernity',
        image: 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=400&h=300&fit=crop',
        price: 1599,
        rating: 4.7,
        reviewCount: 2156,
        duration: '8 days',
        category: 'city',
        highlights: ['Cherry Blossoms', 'Sushi Making', 'Temples'],
      ),
      Destination(
        id: '4',
        name: 'Bali, Indonesia',
        description: 'Tropical paradise with rich culture and beaches',
        image: 'https://images.unsplash.com/photo-1537953773345-d172ccf13cf1?w=400&h=300&fit=crop',
        price: 899,
        rating: 4.6,
        reviewCount: 1876,
        duration: '10 days',
        category: 'cultural',
        highlights: ['Temples', 'Rice Fields', 'Beaches'],
      ),
      Destination(
        id: '5',
        name: 'Queenstown, NZ',
        description: 'Adventure capital of the world',
        image: 'https://images.unsplash.com/photo-1588666309990-d68f08e3d4c6?w=400&h=300&fit=crop',
        price: 2199,
        rating: 4.9,
        reviewCount: 734,
        duration: '6 days',
        category: 'adventure',
        highlights: ['Bungee Jumping', 'Skiing', 'Hiking'],
      ),
      Destination(
        id: '6',
        name: 'Paris, France',
        description: 'City of love with iconic landmarks',
        image: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=400&h=300&fit=crop',
        price: 1499,
        rating: 4.8,
        reviewCount: 3124,
        duration: '7 days',
        category: 'city',
        highlights: ['Eiffel Tower', 'Louvre', 'French Cuisine'],
      ),
    ];
    
    filteredDestinations.value = destinations;
    isLoading.value = false;
  }
  
  void filterByCategory(String category) {
    selectedCategory.value = category;
    if (category == 'all') {
      filteredDestinations.value = destinations;
    } else {
      filteredDestinations.value = destinations
          .where((dest) => dest.category == category)
          .toList();
    }
  }
  
  void searchDestinations(String query) {
    if (query.isEmpty) {
      filterByCategory(selectedCategory.value);
    } else {
      filteredDestinations.value = destinations
          .where((dest) => 
            dest.name.toLowerCase().contains(query.toLowerCase()) ||
            dest.description.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }
}