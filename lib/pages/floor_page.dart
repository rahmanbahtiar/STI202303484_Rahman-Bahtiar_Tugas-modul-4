import 'package:flutter/material.dart';
import '../db/app_database.dart';
import '../models/note.dart';

class FloorPage extends StatefulWidget {
  const FloorPage({super.key});
  @override
  State<FloorPage> createState() => _FloorPageState();
}

class _FloorPageState extends State<FloorPage> {
  AppDatabase? _database;
  final TextEditingController _controller = TextEditingController();
  List<Note> _notes = [];

  @override
  void initState() {
    super.initState();
    _buildDb();
  }

  Future<void> _buildDb() async {
    final db = await $FloorAppDatabase
        .databaseBuilder('floor_notes.db')
        .build();
    _database = db;
    await _load();
  }

  Future<void> _load() async {
    final list = await _database!.noteDao.findAllNotes();
    setState(() => _notes = list);
  }

  Future<void> _add() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    await _database!.noteDao.insertNote(Note(content: text));
    _controller.clear();
    await _load();
  }

  Future<void> _delete(Note note) async {
    await _database!.noteDao.deleteNote(note);
    await _load();
  }

  @override
  void dispose() {
    _database?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Floor ORM')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Catatan (Floor ORM)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: _add, child: const Text('Tambah')),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final n = _notes[index];
                return ListTile(
                  title: Text(n.content),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _delete(n),
                  ),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
