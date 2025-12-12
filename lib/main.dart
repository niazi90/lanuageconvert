import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/controllers/locale_controller.dart';
import 'app/controllers/theme_controller.dart';
import 'app/controllers/destination_controller.dart';
import 'app/views/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp( DevicePreview(builder: (context) => const  MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wanderlust',
      
      // Home screen
      home: const HomeView(),
      
      // Theme
      theme: ThemeData.light().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Colors.black,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          elevation: 0,
        ),
      ),
      
      // Localization
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      translations: AppTranslations(),
      
      // Required delegates
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      
      // Supported locales
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('es', 'ES'),
        Locale('fr', 'FR'),
        Locale('hi', 'IN'),
      ],
      
      // Initialize bindings
      initialBinding: AppBindings(),
    );
  }
}

// Bindings to initialize controllers
class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LocaleController());
    Get.lazyPut(() => ThemeController());
    Get.lazyPut(() => DestinationController());
  }
}

// Simplified translations
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'app_name': 'Wanderlust',
      'slogan': 'Discover Your Next Adventure',
      'home': 'Home',
      'explore': 'Explore',
      'bookings': 'Bookings',
      'profile': 'Profile',
      'greeting': 'Good Morning,',
      'find_tours': 'Find your perfect tour',
      'popular_destinations': 'Popular Destinations',
      'see_all': 'See All',
      'trending': 'Trending Now',
      'best_deals': 'Best Deals',
      'beach': 'Beach',
      'mountain': 'Mountain',
      'city': 'City',
      'cultural': 'Cultural',
      'adventure': 'Adventure',
      'all': 'All',
      'from': 'From',
      'search': 'Search destinations...',
      'rating': 'Rating',
      'book_now': 'Book Now',
      'select_language': 'Select Language',
      'english': 'English',
      'spanish': 'Spanish',
      'french': 'French',
      'hindi': 'Hindi',
      'settings': 'Settings',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'logout': 'Logout',
      'no_bookings': 'No bookings yet',
      'start_exploring': 'Start exploring amazing destinations!',
    },
    'es_ES': {
      'app_name': 'Wanderlust',
      'slogan': 'Descubre Tu Próxima Aventura',
      'home': 'Inicio',
      'explore': 'Explorar',
      'bookings': 'Reservas',
      'profile': 'Perfil',
      'greeting': 'Buenos días,',
      'popular_destinations': 'Destinos Populares',
      'see_all': 'Ver Todos',
      'all': 'Todos',
      'beach': 'Playa',
      'mountain': 'Montaña',
      'city': 'Ciudad',
      'adventure': 'Aventura',
      'from': 'Desde',
      'search': 'Buscar destinos...',
      'select_language': 'Seleccionar Idioma',
      'english': 'Inglés',
      'spanish': 'Español',
      'french': 'Francés',
      'hindi': 'Hindi',
    },
  };
}