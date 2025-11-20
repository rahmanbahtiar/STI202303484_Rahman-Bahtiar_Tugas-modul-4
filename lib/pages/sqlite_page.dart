import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SqlitePage extends StatefulWidget {
  const SqlitePage({super.key});
  @override
  State<SqlitePage> createState() => _SqlitePageState();
}

class _SqlitePageState extends State<SqlitePage> {
  Database? _db;
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> _notes = [];

  @override
  void initState() {
    super.initState();
    _initDb();
  }

  Future<void> _initDb() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'notes.db');

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            content TEXT NOT NULL
          )
        ''');
      },
    );
    await _loadNotes();
  }

  Future<void> _loadNotes() async {
    final list = await _db!.query('notes', orderBy: 'id DESC');
    setState(() => _notes = list);
  }

  Future<void> _addNote() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    await _db!.insert('notes', {'content': text});
    _controller.clear();
    await _loadNotes();
  }

  Future<void> _deleteNote(int id) async {
    await _db!.delete('notes', where: 'id = ?', whereArgs: [id]);
    await _loadNotes();
  }

  @override
  void dispose() {
    _db?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SQLite (sqflite)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Catatan (sqflite)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: _addNote, child: const Text('Tambah')),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final n = _notes[index];
                return ListTile(
                  title: Text(n['content'] ?? ''),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deleteNote(n['id'] as int),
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
