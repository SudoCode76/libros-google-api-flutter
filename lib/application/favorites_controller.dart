import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/book.dart';
import '../data/models/favorite_book.dart';
import '../data/repositories/favorites_repository.dart';
import 'providers.dart';

class FavoritesController extends AutoDisposeNotifier<List<FavoriteBook>> {
  late final FavoritesRepository _repo;
  StreamSubscription<List<FavoriteBook>>? _subscription;

  @override
  List<FavoriteBook> build() {
    _repo = ref.read(favoritesRepositoryProvider);

    // Estado inicial
    state = _repo.getAll();

    // Suscripción al stream del DAO
    _subscription = _repo.watchAll().listen((items) {
      state = items;
    });

    // Cancelar al destruirse
    ref.onDispose(() {
      _subscription?.cancel();
    });

    return state;
  }

  Future<void> add(Book book) => _repo.addFromBook(book);

  Future<void> remove(String id) => _repo.removeById(id);

  bool isFavorite(String id) => _repo.isFavorite(id);
}

final favoritesControllerProvider =
NotifierProvider.autoDispose<FavoritesController, List<FavoriteBook>>(
    FavoritesController.new);

// Útil si quieres consumir el stream directamente desde la UI.
// No es estrictamente necesario para el controller anterior, pero puede servir.
final favoritesStreamProvider = StreamProvider<List<FavoriteBook>>((ref) {
  final repo = ref.watch(favoritesRepositoryProvider);
  return repo.watchAll();
});