import 'package:flutter/material.dart';
import '../api/api_client.dart';
import '../api/api_service.dart';

class ApiPage extends StatefulWidget {
  const ApiPage({super.key});
  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  List<Map<String, dynamic>> _posts = [];
  bool _loading = false;

  Future<void> _fetchPosts() async {
    setState(() => _loading = true);
    try {
      final dio = ApiClient.create();
      final api = ApiService(dio);
      final res = await api.getPosts();
      setState(() => _posts = res);
    } catch (e) {
      debugPrint('API error: $e');
      setState(() => _posts = []);
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API (Retrofit + Dio)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _posts.length,
                itemBuilder: (context, index) {
                  final p = _posts[index];
                  return ListTile(
                    title: Text(p['title'] ?? ''),
                    subtitle: Text('ID: ${p['id'].toString()}'),
                  );
                },
              ),
      ),
    );
  }
}
