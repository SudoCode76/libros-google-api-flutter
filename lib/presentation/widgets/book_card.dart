import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  final String title;
  final List<String> authors;
  final String thumbnailUrl;
  final VoidCallback? onTap;
  final Widget? trailing;

  const BookCard({
    super.key,
    required this.title,
    required this.authors,
    required this.thumbnailUrl,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final authorText = authors.isNotEmpty ? authors.join(', ') : 'Autor desconocido';
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ListTile(
          leading: AspectRatio(
            aspectRatio: 0.7,
            child: thumbnailUrl.isEmpty
                ? Container(
              color: Theme.of(context).colorScheme.surfaceVariant,
              child: const Icon(Icons.menu_book_outlined),
            )
                : CachedNetworkImage(
              imageUrl: thumbnailUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: Theme.of(context).colorScheme.surfaceVariant,
                child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
              errorWidget: (context, url, error) => Container(
                color: Theme.of(context).colorScheme.surfaceVariant,
                child: const Icon(Icons.broken_image_outlined),
              ),
            ),
          ),
          title: Text(title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: Text(authorText, maxLines: 1, overflow: TextOverflow.ellipsis),
          trailing: trailing,
        ),
      ),
    );
  }
}