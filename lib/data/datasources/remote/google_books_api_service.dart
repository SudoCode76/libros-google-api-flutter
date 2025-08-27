import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../models/book.dart';

class GoogleBooksApiService {
  static const String _base = 'https://www.googleapis.com/books/v1';

  final http.Client _client;

  GoogleBooksApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Book>> searchBooks(String query, {int startIndex = 0, int maxResults = 20}) async {
    final uri = Uri.parse('$_base/volumes').replace(
      queryParameters: {
        'q': query,
        'startIndex': '$startIndex',
        'maxResults': '$maxResults',
        // Traer solo campos necesarios para menor payload
        'fields': 'items(id,volumeInfo(title,authors,description,publishedDate,imageLinks/thumbnail))',
      },
    );

    final resp = await _client.get(uri).timeout(const Duration(seconds: 15));
    if (resp.statusCode != 200) {
      throw Exception('Error de API: ${resp.statusCode}');
    }
    final data = json.decode(resp.body) as Map<String, dynamic>;
    final items = (data['items'] as List?) ?? [];
    return items.map((e) => Book.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Book> getBookById(String id) async {
    final uri = Uri.parse('$_base/volumes/$id').replace(
      queryParameters: {
        'fields': 'id,volumeInfo(title,authors,description,publishedDate,imageLinks/thumbnail)',
      },
    );
    final resp = await _client.get(uri).timeout(const Duration(seconds: 15));
    if (resp.statusCode != 200) {
      throw Exception('No se pudo obtener el libro ($id)');
    }
    final data = json.decode(resp.body) as Map<String, dynamic>;
    return Book.fromJson(data);
  }
}