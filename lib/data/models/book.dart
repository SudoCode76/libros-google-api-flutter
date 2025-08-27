import 'package:equatable/equatable.dart';

import '../../core/utils.dart';

class Book extends Equatable {
  final String id;
  final String title;
  final List<String> authors;
  final String description;
  final String publishedDate;
  final String thumbnail;

  const Book({
    required this.id,
    required this.title,
    required this.authors,
    required this.description,
    required this.publishedDate,
    required this.thumbnail,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final info = (json['volumeInfo'] ?? {}) as Map<String, dynamic>;
    final imageLinks = (info['imageLinks'] ?? {}) as Map<String, dynamic>;
    return Book(
      id: json['id']?.toString() ?? '',
      title: info['title']?.toString() ?? 'Sin título',
      authors: (info['authors'] as List?)?.map((e) => e.toString()).toList() ?? const [],
      description: info['description']?.toString() ?? '',
      publishedDate: info['publishedDate']?.toString() ?? '',
      thumbnail: normalizeThumbnailUrl(imageLinks['thumbnail']?.toString()),
    );
  }

  Book copyWith({
    String? id,
    String? title,
    List<String>? authors,
    String? description,
    String? publishedDate,
    String? thumbnail,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      authors: authors ?? this.authors,
      description: description ?? this.description,
      publishedDate: publishedDate ?? this.publishedDate,
      thumbnail: thumbnail ?? this.thumbnail,
    );
  }

  @override
  List<Object?> get props => [id, title, authors, description, publishedDate, thumbnail];
}