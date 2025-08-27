import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../application/favorites_controller.dart';
import '../../../data/models/book.dart';
import '../../widgets/book_card.dart';
import '../../widgets/empty_state.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: favorites.isEmpty
          ? const EmptyState(
        title: 'Aún no tienes favoritos',
        message: 'Añade libros a tu lista desde la pantalla de detalles.',
        icon: Icons.favorite_border,
      )
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final f = favorites[index];
          return Dismissible(
            key: ValueKey(f.id),
            background: Container(
              color: Theme.of(context).colorScheme.errorContainer,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 16),
              child: Icon(Icons.delete, color: Theme.of(context).colorScheme.onErrorContainer),
            ),
            secondaryBackground: Container(
              color: Theme.of(context).colorScheme.errorContainer,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 16),
              child: Icon(Icons.delete, color: Theme.of(context).colorScheme.onErrorContainer),
            ),
            onDismissed: (_) => ref.read(favoritesControllerProvider.notifier).remove(f.id),
            child: BookCard(
              title: f.title,
              authors: f.authors,
              thumbnailUrl: f.thumbnail,
              onTap: () {
                // Navegar a detalles; construimos un Book mínimo con datos locales
                final book = Book(
                  id: f.id,
                  title: f.title,
                  authors: f.authors,
                  description: f.description,
                  publishedDate: f.publishedDate,
                  thumbnail: f.thumbnail,
                );
                context.pushNamed('details', pathParameters: {'id': f.id}, extra: book);
              },
              trailing: IconButton(
                tooltip: 'Quitar de Favoritos',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => ref.read(favoritesControllerProvider.notifier).remove(f.id),
              ),
            ),
          );
        },
      ),
    );
  }
}