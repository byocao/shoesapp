import 'package:shop_app/tabs/home_tab.dart';
import 'package:shop_app/tabs/saved_tab.dart';
import 'package:shop_app/tabs/search_tab.dart';
import 'package:shop_app/widgets/bottom_tabs.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final PageController _tabsPageController;
  int _selectedTab = 0;

  @override
  void initState() {
    _tabsPageController = PageController();
    super.initState();
  }

  @override
  void dispose() {
    _tabsPageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: PageView(
              controller: _tabsPageController,
              onPageChanged: (index) {
                setState(() {
                  _selectedTab = index;
                });
              },
              children: [HomeTab(), SearchTab(), SavedTab()],
            ),
          ),
          BottomTabs(
            selectedTab: _selectedTab,
            tabPressed: (index) {
              _tabsPageController.animateToPage(
                index,
                duration: Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
              );
            },
          ),
        ],
      ),
    );
  }
}
