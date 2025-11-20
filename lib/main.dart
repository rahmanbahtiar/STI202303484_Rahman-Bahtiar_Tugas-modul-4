import 'package:flutter/material.dart';
import 'pages/prefs_page.dart';
import 'pages/file_page.dart';
import 'pages/sqlite_page.dart';
import 'pages/floor_page.dart';
import 'pages/api_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TugasModul4App());
}

class TugasModul4App extends StatelessWidget {
  const TugasModul4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Modul 4',
      theme: ThemeData(useMaterial3: true),
      home: const HomeTabs(),
    );
  }
}

class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> with TickerProviderStateMixin {
  late final TabController _tab = TabController(length: 5, vsync: this);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Modul 4'),
        bottom: TabBar(controller: _tab, tabs: const [
          Tab(text: 'Prefs'),
          Tab(text: 'File'),
          Tab(text: 'SQLite'),
          Tab(text: 'Floor'),
          Tab(text: 'API'),
        ]),
      ),
      body: TabBarView(controller: _tab, children: const [
        PrefsPage(),
        FilePage(),
        SqlitePage(),
        FloorPage(),
        ApiPage(),
      ]),
    );
  }
}
