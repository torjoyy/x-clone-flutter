import 'package:flutter/material.dart';
import 'package:X/core/theme/app_colors.dart';
import 'package:X/core/theme/app_typography.dart';
import 'package:X/core/widgets/bottom_navbar.dart';
import 'package:X/core/widgets/side_menu.dart';
import 'package:X/pages/chats.dart';
import 'package:X/pages/feedPage.dart';
import 'package:X/pages/notification.dart';
import 'package:X/pages/search.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Feedpage(),
    const SearchPage(),
    const NotificationPage(),
    const ChatsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: AppColors.background,

      // AppBar
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: Image.asset('assets/logo.png', height: 32, width: 32),
        leading: GestureDetector(
          onTap: () {
            scaffoldKey.currentState?.openDrawer();
          },
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/profile.png'),
            ),
          ),
        ),
      ),

      // Side Menu
      drawer: const SideMenu(),

      // Body
      body: _pages[_selectedIndex],

      // Bottom NavigationBar (আলাদা উইজেট কল করা হলো)
      bottomNavigationBar: BottomNavbar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
