import 'package:flutter/material.dart';
import 'package:testestore/pages/groupPage.dart';
import 'package:testestore/pages/homePage.dart';

class Tabpage extends StatefulWidget {
  @override
  State<Tabpage> createState() => _TabpageState();
}

class _TabpageState extends State<Tabpage> {
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pageSelected = [
    {"index": 0, "page": Grouppage()},
    {"index": 1, "page": Homepage()},
  ];

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        selectedIndex: _currentPage,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.group_outlined),
            label: '',
            selectedIcon: Icon(Icons.group),
          ),
          NavigationDestination(
            icon: Icon(Icons.person_2_outlined),
            label: '',
            selectedIcon: Icon(Icons.person_2),
          ),
        ],
      ),
      body: _pageSelected[_currentPage]["page"],
    );
  }
}
