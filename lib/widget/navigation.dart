import 'package:flutter/material.dart';
import '../screens/home.dart';
import '../screens/favorite.dart';
import '../screens/profile.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _favoriteCountries = [];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _toggleFavorite(Map<String, dynamic> country) {
    setState(() {
      final exists = _favoriteCountries.any(
        (c) => c['name'] == country['name'],
      );
      if (exists) {
        _favoriteCountries.removeWhere((c) => c['name'] == country['name']);
      } else {
        _favoriteCountries.add(country);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(
        onToggleFavorite: _toggleFavorite,
        favoriteCountries: _favoriteCountries,
      ),
      FavoritePage(
        favoriteCountries: _favoriteCountries,
        onToggleFavorite: _toggleFavorite,
      ),
      ProfilePage(onHomeTap: () => _onTabTapped(0)),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorite'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
