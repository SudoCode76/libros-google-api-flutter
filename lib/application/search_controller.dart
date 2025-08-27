import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/book.dart';
import '../data/repositories/books_repository.dart';
import 'providers.dart';

enum SearchStatus { idle, loading, success, empty, error }

class SearchState {
  final String query;
  final SearchStatus status;
  final List<Book> results;
  final String? errorMessage;

  const SearchState({
    this.query = '',
    this.status = SearchStatus.idle,
    this.results = const [],
    this.errorMessage,
  });

  SearchState copyWith({
    String? query,
    SearchStatus? status,
    List<Book>? results,
    String? errorMessage,
  }) {
    return SearchState(
      query: query ?? this.query,
      status: status ?? this.status,
      results: results ?? this.results,
      errorMessage: errorMessage,
    );
  }
}

class SearchController extends StateNotifier<SearchState> {
  final BooksRepository _repo;

  SearchController(this._repo) : super(const SearchState());

  Future<void> search(String query) async {
    final q = query.trim();
    if (q.isEmpty) {
      state = state.copyWith(
        query: q,
        status: SearchStatus.empty,
        results: const [],
        errorMessage: null,
      );
      return;
    }

    state = state.copyWith(query: q, status: SearchStatus.loading, errorMessage: null);

    try {
      final items = await _repo.search(q);
      if (items.isEmpty) {
        state = state.copyWith(status: SearchStatus.empty, results: const []);
      } else {
        state = state.copyWith(status: SearchStatus.success, results: items);
      }
    } catch (e) {
      state = state.copyWith(status: SearchStatus.error, errorMessage: e.toString());
    }
  }
}

final searchControllerProvider =
StateNotifierProvider<SearchController, SearchState>((ref) {
  final repo = ref.watch(booksRepositoryProvider);
  return SearchController(repo);
});