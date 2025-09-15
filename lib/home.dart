import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tut/pages/calls.dart';
import 'package:tut/pages/chats.dart';
import 'package:tut/pages/communities.dart';
import 'package:tut/pages/settings.dart';
import 'package:tut/pages/updates.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

int _currentScreenIndex = 3;
List<Widget> _screens = [
  Updates(),
  Calls(),
  Communities(),
  Chats(),
  Settings(),
];

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentScreenIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentScreenIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        selectedFontSize: 12,
        unselectedFontSize: 10,
        backgroundColor: Color.fromRGBO(255, 255, 255, 0.1),

        onTap: (index) {
          setState(() {
            _currentScreenIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              _currentScreenIndex == 0
                  ? CupertinoIcons.circle_fill
                  : CupertinoIcons.circle,
            ),
            label: 'Updates',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _currentScreenIndex == 1
                  ? CupertinoIcons.phone_fill
                  : CupertinoIcons.phone,
            ),
            label: 'Calls',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _currentScreenIndex == 2
                  ? CupertinoIcons.group_solid
                  : CupertinoIcons.group,
            ),
            label: 'Communities',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _currentScreenIndex == 3
                  ? CupertinoIcons.chat_bubble_2_fill
                  : CupertinoIcons.chat_bubble_2,
            ),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _currentScreenIndex == 4
                  ? CupertinoIcons.settings_solid
                  : CupertinoIcons.settings,
            ),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
