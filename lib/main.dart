import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/di/injection_container.dart' as di;
import 'features/todo/presentation/pages/todos_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    try {
      // If google-services.json isn't present, this will fail. We let it fail gracefully
      // so the Isar part of the app can still be tested and demonstrated.
      await Firebase.initializeApp();
    } catch (e) {
      debugPrint('Firebase not initialized fully: $e');
    }

    await di.init();

    runApp(const MyApp());
  } catch (e, stacktrace) {
    runApp(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Initialization Error:\n$e\n\nStacktrace:\n$stacktrace',
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Todo Multi-Source',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MainTabScreen(),
    );
  }
}

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    TodosPage(sourceName: 'local'),
    TodosPage(sourceName: 'remote'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.sd_storage),
            label: 'Local (Isar)',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: 'Cloud (Firebase)',
          ),
        ],
      ),
    );
  }
}
