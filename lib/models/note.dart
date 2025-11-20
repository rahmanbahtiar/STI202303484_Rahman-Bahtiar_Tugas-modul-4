import 'package:floor/floor.dart';

@entity
class Note {
  @primaryKey
  final int? id;
  final String content;

  Note({this.id, required this.content});
}
