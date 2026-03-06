import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/view/screens/calendar/calendar.dart';
import 'package:focus_well/view/screens/health_assistant/health_assistant.dart';
import 'package:focus_well/view/screens/home/home.dart';
import 'package:focus_well/view/screens/settings/settings.dart';
import 'package:focus_well/view/screens/smart_suggestion/smart_suggestion.dart';

class BottomNavBar extends StatefulWidget {
  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;
  void _getCurrentIndex(int index) => setState(() {
    _currentIndex = index;
  });
  final List<Map<String, dynamic>> _items = [
    {'icon': Assets.imagesHome, 'label': 'Home'},
    {'icon': Assets.imagesCalendar, 'label': 'Calender'},
    {'icon': Assets.imagesMood, 'label': 'Mood'},
    {'icon': Assets.imagesHealth, 'label': 'Health Assistant'},
    {'icon': Assets.imagesSettings, 'label': 'Setting'},
  ];

  final _key = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      Home(),
      Calendar(),
      SmartSuggestion(),
      HealthAssistant(),
      Settings(),
    ];
    return Scaffold(
      key: _key,
      body: _screens[_currentIndex],
      bottomNavigationBar: _buildNavBar(_items),
    );
  }

  Stack _buildNavBar(List<Map<String, dynamic>> _items) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 55,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: kTertiaryColor.withValues(alpha: .26),
                blurRadius: 24,
                offset: Offset(0, -4),
              ),
            ],
            color: kPrimaryColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: BottomNavigationBar(
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            selectedLabelStyle: TextStyle(
              fontSize: 10,
              color: kTertiaryColor,
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: kTertiaryColor.withValues(alpha: 0.6),
            ),
            selectedFontSize: 10,
            unselectedFontSize: 10,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            backgroundColor: Colors.transparent,
            selectedItemColor: kSecondaryColor,
            unselectedItemColor: kHintColor,
            currentIndex: _currentIndex,
            onTap: (index) => _getCurrentIndex(index),
            items: List.generate(_items.length, (index) {
              var data = _items[index];
              return BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: ImageIcon(AssetImage(data["icon"]), size: 20),
                ),
                label: index == 2 ? '' : data["label"],
              );
            }),
          ),
        ),
        Positioned(
          bottom: 0,
          top: -45,
          left: 0,
          right: 0,
          child: Center(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex = 2;
                });
              },
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kSecondaryColor,
                  border: Border.all(color: kPrimaryColor, width: 5),
                  boxShadow: [
                    BoxShadow(
                      color: kTertiaryColor.withValues(alpha: .26),
                      blurRadius: 24,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),
                child: Center(
                  child: Image.asset(Assets.imagesMood, height: 24),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
