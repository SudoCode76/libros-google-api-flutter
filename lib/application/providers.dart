import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../data/datasources/local/favorites_dao.dart';
import '../data/datasources/remote/google_books_api_service.dart';
import '../data/repositories/books_repository.dart';
import '../data/repositories/favorites_repository.dart';

// Infra
final httpClientProvider = Provider<http.Client>((ref) => http.Client());

final googleBooksApiProvider = Provider<GoogleBooksApiService>(
      (ref) => GoogleBooksApiService(client: ref.watch(httpClientProvider)),
);

// Repos
final booksRepositoryProvider = Provider<BooksRepository>(
      (ref) => BooksRepository(ref.watch(googleBooksApiProvider)),
);

final favoritesRepositoryProvider = Provider<FavoritesRepository>(
      (ref) => FavoritesRepository(FavoritesDao()),
);