import 'package:floor/floor.dart';
import '../models/note.dart';

@dao
abstract class NoteDao {
  @Query('SELECT * FROM Note ORDER BY id DESC')
  Future<List<Note>> findAllNotes();

  @Query('SELECT * FROM Note WHERE id = :id')
  Stream<Note?> findNoteById(int id);

  @insert
  Future<int> insertNote(Note note);

  @delete
  Future<int> deleteNote(Note note);
}
