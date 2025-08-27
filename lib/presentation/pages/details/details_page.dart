import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/favorites_controller.dart';
import '../../../application/providers.dart';
import '../../../data/models/book.dart';

class DetailsPage extends ConsumerStatefulWidget {
  final String bookId;
  final Object? bookExtra;

  const DetailsPage({
    super.key,
    required this.bookId,
    this.bookExtra,
  });

  @override
  ConsumerState<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends ConsumerState<DetailsPage> {
  Book? _book;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.bookExtra is Book) {
      _book = widget.bookExtra as Book;
    } else {
      _fetchById();
    }
  }

  Future<void> _fetchById() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final repo = ref.read(booksRepositoryProvider);
      final b = await repo.getById(widget.bookId);
      setState(() {
        _book = b;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final favs = ref.watch(favoritesControllerProvider);
    final isFav = favs.any((f) => f.id == widget.bookId);

    return Scaffold(
      appBar: AppBar(title: const Text('Detalles del libro')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 56),
              const SizedBox(height: 12),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _fetchById,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      )
          : _book == null
          ? const SizedBox.shrink()
          : _DetailsContent(
        book: _book!,
        isFavorite: isFav,
        onToggleFavorite: () async {
          final ctrl = ref.read(favoritesControllerProvider.notifier);
          if (isFav) {
            await ctrl.remove(_book!.id);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Eliminado de Favoritos')),
              );
            }
          } else {
            await ctrl.add(_book!);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Añadido a Favoritos')),
              );
            }
          }
        },
      ),
    );
  }
}

class _DetailsContent extends StatelessWidget {
  final Book book;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const _DetailsContent({
    required this.book,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authors = book.authors.isNotEmpty ? book.authors.join(', ') : 'Autor desconocido';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (book.thumbnail.isNotEmpty)
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  book.thumbnail,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(book.title, style: theme.textTheme.headlineSmall, textAlign: TextAlign.start),
          const SizedBox(height: 8),
          Text(authors, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          if (book.publishedDate.isNotEmpty)
            Text('Publicado: ${book.publishedDate}', style: theme.textTheme.bodySmall),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onToggleFavorite,
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            label: Text(isFavorite ? 'Quitar de Favoritos' : 'Añadir a Favoritos'),
          ),
          const SizedBox(height: 24),
          Text('Descripción', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            book.description.isNotEmpty ? book.description : 'Sin descripción disponible.',
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.start,
          ),
        ],
      ),
    );
  }
}