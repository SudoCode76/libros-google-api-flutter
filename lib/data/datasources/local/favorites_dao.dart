import 'package:hive/hive.dart';

import '../../models/favorite_book.dart';

class FavoritesDao {
  static const String boxName = 'favorites';

  Box<FavoriteBook> get _box => Hive.box<FavoriteBook>(boxName);

  List<FavoriteBook> getAll() {
    return _box.values.toList(growable: false);
  }

  Stream<List<FavoriteBook>> watchAll() async* {
    yield getAll();
    yield* _box.watch().map((_) => getAll());
  }

  Future<void> put(FavoriteBook book) async {
    await _box.put(book.id, book);
  }

  Future<void> remove(String id) async {
    await _box.delete(id);
  }

  bool exists(String id) {
    return _box.containsKey(id);
  }

  FavoriteBook? getById(String id) {
    return _box.get(id);
  }
}