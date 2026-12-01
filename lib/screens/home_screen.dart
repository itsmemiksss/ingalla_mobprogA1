import 'package:flutter/material.dart';
import 'package:ingalla_mobprog/constants.dart';
import 'package:ingalla_mobprog/screens/newsfeed_screen.dart';
import 'package:ingalla_mobprog/screens/notifications_screen.dart';
import 'package:ingalla_mobprog/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final PageController pageController = PageController();

  final List<String> titles = [
    'Facebook',
    'Notifications',
    'Mico Ingalla',
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void onTapped(int index) {
    setState(() {
      selectedIndex = index;
    });

    pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        title: Text(
          titles[selectedIndex],
          style: const TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: PageView(
        controller: pageController,
        onPageChanged: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        children: const [
          NewsfeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onTapped,
        selectedItemColor: const Color(0xFF1877F2),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Mico Ingalla',
          ),
        ],
      ),
    );
  }
}