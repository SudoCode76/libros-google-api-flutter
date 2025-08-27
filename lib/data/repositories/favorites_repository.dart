import '../datasources/local/favorites_dao.dart';
import '../models/book.dart';
import '../models/favorite_book.dart';

class FavoritesRepository {
  final FavoritesDao _dao;

  FavoritesRepository(this._dao);

  Stream<List<FavoriteBook>> watchAll() => _dao.watchAll();

  List<FavoriteBook> getAll() => _dao.getAll();

  Future<void> addFromBook(Book book) async {
    final fav = FavoriteBook.fromBook(
      id: book.id,
      title: book.title,
      authors: book.authors,
      thumbnail: book.thumbnail,
      publishedDate: book.publishedDate,
      description: book.description,
    );
    await _dao.put(fav);
  }

  Future<void> removeById(String id) => _dao.remove(id);

  bool isFavorite(String id) => _dao.exists(id);

  FavoriteBook? getById(String id) => _dao.getById(id);
}