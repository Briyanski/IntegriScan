import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/discovery_screen.dart';
import 'screens/scan_screen.dart';
import 'screens/progress_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const SkinHealthApp());
}

class SkinHealthApp extends StatelessWidget {
  const SkinHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF0E9B8A); // teal - calm/clinical but friendly

    return MaterialApp(
      title: 'DermaScan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF6F8F8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black87,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        fontFamily: 'Roboto',
      ),
      home: const RootShell(),
    );
  }
}

/// Holds the 4 primary tabs (Home, Discover, Progress, Account) and
/// treats Scan as a modal/center action rather than a persistent tab,
/// which is the common pattern for "big scan button in the middle".
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  final _pages = const [
    HomeScreen(),
    DiscoveryScreen(),
    SizedBox.shrink(), // placeholder for scan slot, never shown
    ProgressScreen(),
    ProfileScreen(),
  ];

  void _openScan() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ScanScreen()),
    );
  }

  void _onTap(int i) {
    if (i == 2) {
      _openScan();
      return;
    }
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _index == 2 ? 0 : _index,
        children: _pages,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _ScanFab(onTap: _openScan),
      bottomNavigationBar: _BottomBar(
        currentIndex: _index,
        onTap: _onTap,
      ),
    );
  }
}

class _ScanFab extends StatelessWidget {
  final VoidCallback onTap;
  const _ScanFab({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 68,
      height: 68,
      child: FloatingActionButton(
        onPressed: onTap,
        elevation: 4,
        backgroundColor: scheme.primary,
        shape: const CircleBorder(),
        child: const Icon(Icons.camera_alt_rounded, size: 30, color: Colors.white),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomBar({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.white,
      height: 66,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: Icons.home_rounded, label: 'Home', selected: currentIndex == 0, onTap: () => onTap(0), color: scheme.primary),
          _NavItem(icon: Icons.menu_book_rounded, label: 'Discover', selected: currentIndex == 1, onTap: () => onTap(1), color: scheme.primary),
          const SizedBox(width: 48), // space reserved for the notch/FAB
          _NavItem(icon: Icons.show_chart_rounded, label: 'Progress', selected: currentIndex == 3, onTap: () => onTap(3), color: scheme.primary),
          _NavItem(icon: Icons.person_rounded, label: 'Account', selected: currentIndex == 4, onTap: () => onTap(4), color: scheme.primary),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color color;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final c = selected ? color : Colors.grey;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: c, size: 24),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(color: c, fontSize: 11, fontWeight: selected ? FontWeight.w600 : FontWeight.normal)),
          ],
        ),
      ),
    );
  }
}