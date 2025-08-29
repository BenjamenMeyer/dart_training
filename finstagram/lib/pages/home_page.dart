import 'package:finstagram/pages/feed_page.dart';
import 'package:finstagram/pages/profile_page.dart';
import 'package:finstagram/widgets/finstagram_title.dart';
import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    return _homePage();
  }
}

class _homePage extends State<HomePage> {
  int _currentPage = 0;

  final List<Widget> _pages = [
    FeedPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: FinstagramTitleWidget(),
        actions: [
          GestureDetector(
            onTap: () {
            },
            child: const Icon(
              Icons.add_a_photo,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 8.0,
              right: 8.0,
            ),
            child: GestureDetector(
              onTap: () {
              },
              child: const Icon(
                Icons.logout,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _bottomNavigation(),
      body: _pages[_currentPage],
    );
  }

  Widget _bottomNavigation() {
    return BottomNavigationBar(
      currentIndex: _currentPage,
      onTap: (_index) {
        setState(() {
          _currentPage = _index;
        });
      },
      items: const [
        BottomNavigationBarItem(
          label: "Feed",
          icon: Icon(
            Icons.feed
          ),
        ),
        BottomNavigationBarItem(
          label: "Profile",
          icon: Icon(
              Icons.account_box,
          ),
        ),
      ],
    );
  }
}