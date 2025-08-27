import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../application/search_controller.dart';
import '../../widgets/book_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_indicator.dart';


class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  void _onSearch() {
    final q = _controller.text.trim();
    ref.read(searchControllerProvider.notifier).search(q);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Books'),
        actions: [
          IconButton(
            tooltip: 'Favoritos',
            onPressed: () => context.pushNamed('favorites'),
            icon: const Icon(Icons.favorite_outline),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _onSearch(),
                    decoration: const InputDecoration(
                      labelText: 'Buscar libros',
                      hintText: 'Ej: Clean Code',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: _onSearch,
                  icon: const Icon(Icons.search),
                  label: const Text('Buscar'),
                ),
              ],
            ),
          ),
          Expanded(child: _buildBody(state)),
        ],
      ),
    );
  }

  Widget _buildBody(SearchState state) {
    switch (state.status) {
      case SearchStatus.idle:
        return const EmptyState(
          title: 'Encuentra tu próximo libro',
          message: 'Escribe un término y presiona Buscar.',
          icon: Icons.menu_book_outlined,
        );
      case SearchStatus.loading:
        return const LoadingIndicator();
      case SearchStatus.empty:
        return const EmptyState(
          title: 'Sin resultados',
          message: 'Prueba con otras palabras clave.',
          icon: Icons.search_off_outlined,
        );
      case SearchStatus.error:
        return ErrorView(
          message: state.errorMessage ?? 'Error desconocido',
          onRetry: _onSearch,
        );
      case SearchStatus.success:
        return ListView.builder(
          itemCount: state.results.length,
          itemBuilder: (context, index) {
            final book = state.results[index];
            return BookCard(
              title: book.title,
              authors: book.authors,
              thumbnailUrl: book.thumbnail,
              onTap: () => context.pushNamed(
                'details',
                pathParameters: {'id': book.id},
                extra: book,
              ),
            );
          },
        );
    }
  }
}