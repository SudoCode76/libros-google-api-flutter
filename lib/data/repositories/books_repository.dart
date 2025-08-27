import '../datasources/remote/google_books_api_service.dart';
import '../models/book.dart';

class BooksRepository {
  final GoogleBooksApiService _api;

  BooksRepository(this._api);

  Future<List<Book>> search(String query, {int startIndex = 0, int maxResults = 20}) {
    return _api.searchBooks(query, startIndex: startIndex, maxResults: maxResults);
  }

  Future<Book> getById(String id) {
    return _api.getBookById(id);
  }
}