import 'package:flutter/material.dart';

import 'package:quran_app/features/adkhar/presentation/screens/adhkar_screen.dart';
import 'package:quran_app/features/listening/presentation/screens/listening_screen.dart';

import 'package:quran_app/features/home/presentation/screens/widgets/home_screen_body.dart';
import 'package:quran_app/features/read_quran/presentation/screens/read_quran.dart';
import 'package:quran_app/features/setting/presentation/screens/setting_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreenBody(),
    ReadingQuranScreen(),
    ListeningScreen(),
    AdhkarScreen(),
    SettingScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 223, 198),
      
      body: SafeArea(child: _screens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: const Color.fromARGB(255, 2, 67, 120),
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Quran'),
          BottomNavigationBarItem(
            icon: Icon(Icons.headphones),
            label: 'listening',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.mosque), label: 'Adhkar'),

          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
