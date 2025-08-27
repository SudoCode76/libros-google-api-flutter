import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app_router.dart';
import 'core/theme.dart';
import 'data/models/favorite_book.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init Hive and open boxes
  await Hive.initFlutter();
  Hive.registerAdapter(FavoriteBookAdapter());
  await Hive.openBox<FavoriteBook>('favorites');

  runApp(const ProviderScope(child: GoogleBooksApp()));
}

class GoogleBooksApp extends StatelessWidget {
  const GoogleBooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = AppRouter.router;
    return MaterialApp.router(
      title: 'Google Books',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}