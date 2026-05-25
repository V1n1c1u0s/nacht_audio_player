import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/navigation_provider.dart';
import '../widgets/mini_player.dart';
import 'library_page.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationProvider);

    return Scaffold(
      body: Stack(
        children: [
          // IndexedStack mantém todas as páginas vivas — sem rebuild ao navegar
          IndexedStack(
            index: selectedIndex,
            children: const [
              LibraryPage(),
              Center(child: Text('Coming Soon')), // Search
              Center(child: Text('Coming Soon')), // Download
              Center(child: Text('Coming Soon')), // Settings
            ],
          ),
          const Align(
            alignment: Alignment.bottomCenter,
            child: MiniPlayer(),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: ref.read(navigationProvider.notifier).setIndex,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
              icon: Icon(Icons.download), label: 'Download'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}