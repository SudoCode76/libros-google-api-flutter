import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'presentation/pages/details/details_page.dart';
import 'presentation/pages/favorites/favorites_page.dart';
import 'presentation/pages/search/search_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: 'search',
        builder: (context, state) => const SearchPage(),
        routes: [
          GoRoute(
            path: 'details/:id',
            name: 'details',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              final extra = state.extra; // Puede ser un Book
              return DetailsPage(bookId: id, bookExtra: extra);
            },
          ),
          GoRoute(
            path: 'favorites',
            name: 'favorites',
            builder: (context, state) => const FavoritesPage(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(child: Text(state.error.toString())),
    ),
  );
}