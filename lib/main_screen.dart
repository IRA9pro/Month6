import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:month6/screens/book_screen.dart';
import 'package:month6/screens/character_screen.dart';
import 'package:month6/screens/house_screen.dart';
import 'package:month6/screens/spell_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final PageController _pageController = PageController();
  int _selectedIndex = 0;
  bool _isBottomBarVisible = true;

  // Dark Theme Colors
  final Color bgDark = const Color(0xFF0B1222); // Deep Navy
  final Color accentGold = const Color(0xFFFFD700);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDark,
      body: NestedScrollView(
        floatHeaderSlivers: true,
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          // 1. Title & Icon (Collapsible)
          SliverAppBar(
            backgroundColor: bgDark,
            floating: true,
            snap: true,
            elevation: 0,
            title: const Text(
              'Harry Potter',
              style: TextStyle(fontFamily: 'Serif', fontSize: 24),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: CircleAvatar(
                  backgroundColor: Colors.white10,
                  child: Icon(Icons.bolt, color: accentGold),
                ),
              ),
            ],
          ),
          // 2. Search Bar (Collapsible)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search spells, characters...',
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(Icons.search, color: Colors.white54),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
        ],
        // 3. Swipeable Screens
        body: NotificationListener<UserScrollNotification>(
          onNotification: (notification) {
            if (notification.direction == ScrollDirection.reverse) {
              if (_isBottomBarVisible) setState(() => _isBottomBarVisible = false);
            } else if (notification.direction == ScrollDirection.forward) {
              if (!_isBottomBarVisible) setState(() => _isBottomBarVisible = true);
            }
            return true;
          },
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _selectedIndex = index),
            children: const [
              CharacterScreen(),
              BookScreen(),
              HouseScreen(),
              SpellScreen(),
            ],
          ),
        ),
      ),
      // 4. Hiding Bottom Bar
      bottomNavigationBar: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        height: _isBottomBarVisible ? 90 : 0,
        child: Wrap(
          children: [
            BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) {
                _pageController.animateToPage(index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut);
              },
              backgroundColor: bgDark,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: accentGold,
              unselectedItemColor: Colors.white38,
              showUnselectedLabels: false, // Only show heading when selected
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Characters'),
                BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Books'),
                BottomNavigationBarItem(icon: Icon(Icons.fort), label: 'Houses'),
                BottomNavigationBarItem(icon: Icon(Icons.auto_fix_high), label: 'Spells'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}