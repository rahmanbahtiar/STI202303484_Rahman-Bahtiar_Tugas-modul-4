import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class FilePage extends StatefulWidget {
  const FilePage({super.key});
  @override
  State<FilePage> createState() => _FilePageState();
}

class _FilePageState extends State<FilePage> {
  final TextEditingController _controller = TextEditingController();
  String _fileContent = '';

  Future<String> get _localPath async {
    final dir = await getApplicationDocumentsDirectory();
    return dir.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/saved_text.txt');
  }

  Future<void> _writeFile() async {
    final file = await _localFile;
    await file.writeAsString(_controller.text);
    _controller.clear();
    await _readFile();
  }

  Future<void> _readFile() async {
    try {
      final file = await _localFile;
      final content = await file.readAsString();
      setState(() => _fileContent = content);
    } catch (e) {
      setState(() => _fileContent = '');
    }
  }

  Future<void> _deleteFile() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        await file.delete();
      }
      setState(() => _fileContent = '');
    } catch (e) {}
  }

  @override
  void initState() {
    super.initState();
    _readFile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('File Storage')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Tulis sesuatu untuk disimpan ke file',
              border: OutlineInputBorder(),
            ),
            minLines: 1,
            maxLines: 3,
          ),
          const SizedBox(height: 8),
          Row(children: [
            ElevatedButton(onPressed: _writeFile, child: const Text('Simpan ke file')),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _readFile, child: const Text('Baca file')),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _deleteFile, child: const Text('Hapus file')),
          ]),
          const SizedBox(height: 12),
          const Text('Isi file:'),
          const SizedBox(height: 8),
          Expanded(child: SingleChildScrollView(child: Text(_fileContent.isEmpty ? '(kosong)' : _fileContent))),
        ]),
      ),
    );
  }
}
