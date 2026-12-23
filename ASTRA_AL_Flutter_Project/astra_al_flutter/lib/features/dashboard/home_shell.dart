import 'package:flutter/material.dart';
import '../subjects/subjects_page.dart';
import '../focus/focus_page.dart';
import '../wellness/wellness_page.dart';
import 'dashboard_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;

  final pages = const [
    DashboardPage(),
    SubjectsPage(),
    FocusPage(),
    WellnessPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: index, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'Subjects'),
          NavigationDestination(icon: Icon(Icons.timer_rounded), label: 'Focus'),
          NavigationDestination(icon: Icon(Icons.spa_rounded), label: 'Relax'),
        ],
      ),
    );
  }
}
