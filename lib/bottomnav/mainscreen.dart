
import 'package:bhagavadgita/bottomnav/bottomnav.dart';
import 'package:bhagavadgita/bottomnav/homescreen.dart';
import 'package:bhagavadgita/bottomnav/profilescreen.dart';
import 'package:bhagavadgita/chapters/allchapetersscreen.dart';
import 'package:bhagavadgita/slokas/chaptersinsideslokas1.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int selectedIndex = 0;

   void navigateToTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    final List<Widget> screens = [
      HomeScreen(
        onChaptersTap: () {
          navigateToTab(1);
        },
      ),
ChaptersScreen(
  onHomeTap: () {
    setState(() {
      selectedIndex = 0;
    });
  },
),
      // ChaptersScreen(
      //   onHomeTap: () {
      //     navigateToTab(0);
      //   }, onBackTap: () {  },
      // ),

      ChaptersInSideClokas(
        onBackTap: () {
          navigateToTab(1);
        },
      ),

    ProfileScreen(
  onBackTap: () {
    navigateToTab(2);
  },
),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: selectedIndex,
        onTap: (index) {
          navigateToTab(index);
        },
      ),
    );
  }
}
