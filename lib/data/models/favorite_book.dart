import 'package:hive/hive.dart';

// Si usas un Adapter manual, NO necesitas el part ni el build_runner
// part 'favorite_book.g.dart';

@HiveType(typeId: 1)
class FavoriteBook {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final List<String> authors;

  @HiveField(3)
  final String thumbnail;

  @HiveField(4)
  final String publishedDate;

  @HiveField(5)
  final String description;

  const FavoriteBook({
    required this.id,
    required this.title,
    required this.authors,
    required this.thumbnail,
    required this.publishedDate,
    required this.description,
  });

  factory FavoriteBook.fromBook({
    required String id,
    required String title,
    required List<String> authors,
    required String thumbnail,
    required String publishedDate,
    required String description,
  }) {
    return FavoriteBook(
      id: id,
      title: title,
      authors: authors,
      thumbnail: thumbnail,
      publishedDate: publishedDate,
      description: description,
    );
  }
}

// Implementación manual del TypeAdapter (sin build_runner)
class FavoriteBookAdapter extends TypeAdapter<FavoriteBook> {
  @override
  final int typeId = 1;

  @override
  FavoriteBook read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final Map<int, dynamic> fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };

    return FavoriteBook(
      id: fields[0] as String,
      title: fields[1] as String,
      authors: (fields[2] as List).cast<String>(),
      thumbnail: fields[3] as String,
      publishedDate: fields[4] as String,
      description: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteBook obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.authors)
      ..writeByte(3)
      ..write(obj.thumbnail)
      ..writeByte(4)
      ..write(obj.publishedDate)
      ..writeByte(5)
      ..write(obj.description);
  }
}