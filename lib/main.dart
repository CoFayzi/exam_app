import 'package:exam/safety_screen.dart';
import 'package:flutter/material.dart';
import 'detail_screen.dart';
import 'guides_screen.dart';

void main() {
  runApp(const WhaleApp());
}

class WhaleApp extends StatelessWidget {
  const WhaleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whale Guide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Arial'),
      home: const MainScreen(),
    );

  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    DetailScreen (),
    GuidesScreen(),
    SafetyScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Detail"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Guides"),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle_rounded), label: "Safety"),
        ],
      ),
    );
  }
}
