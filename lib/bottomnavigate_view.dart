import 'package:edsurance_app/alert_view.dart';
import 'package:edsurance_app/theme_colors/colors.dart';
import 'package:edsurance_app/view/assessment_view/assessment_view.dart';
import 'package:edsurance_app/view/settings_view/settings.dart';
import 'package:flutter/material.dart';

import 'homepage_view.dart';

class BottomNavigateView extends StatefulWidget {
  final String? pageNo;
  const BottomNavigateView({super.key, this.pageNo});

  @override
  State<BottomNavigateView> createState() => _BottomNavigateViewState();
}

class _BottomNavigateViewState extends State<BottomNavigateView> {
  int _selectedIndex = 0;
  List<Widget> pages = [
    HomePageView(),
    AlertView(),
    AssessmentView(),
    SettingsView(),
  ];

  @override
  void initState() {
    if (widget.pageNo != null) {
      _selectedIndex = int.parse(widget.pageNo!);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _selectedIndex == 0,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (!didPop && _selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: pages[_selectedIndex],
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: Offset(0, -1),
                ),
              ],
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              selectedItemColor: Themes.themeColor,
              unselectedItemColor: Colors.grey,
              currentIndex: _selectedIndex,
              type: BottomNavigationBarType.fixed,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.notifications_active),
                  label: "Alerts",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.assessment_outlined),
                  label: "Assessment",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: "Settings",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
