import 'package:flutter/material.dart';

import '../controllers/app_controller.dart';
import '../screens/mainScreen/explore_screen.dart';
import '../screens/mainScreen/home_screen.dart';
import '../screens/mainScreen/my_trip_screen.dart';
import '../screens/mainScreen/profile_screen.dart';
import '../screens/mainScreen/wishlist_screen.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Root navigation shell with 5-tab bottom bar and IndexedStack.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key, required this.controller});

  final AppController controller;

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  void _switchTab(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            controller: widget.controller,
            onSwitchTab: _switchTab,
          ),
          ExploreScreen(
            controller: widget.controller,
            onSwitchTab: _switchTab,
          ),
          WishlistScreen(
            controller: widget.controller,
            onSwitchTab: _switchTab,
          ),
          MyTripScreen(
            controller: widget.controller,
            onSwitchTab: _switchTab,
          ),
          ProfileScreen(
            controller: widget.controller,
            onSwitchTab: _switchTab,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.outlineVariant),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _switchTab,
          selectedLabelStyle: AppTextStyles.labelSm.copyWith(
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: AppTextStyles.labelSm,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined),
              activeIcon: Icon(Icons.explore_rounded),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border_rounded),
              activeIcon: Icon(Icons.favorite_rounded),
              label: 'Wishlist',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.luggage_outlined),
              activeIcon: Icon(Icons.luggage_rounded),
              label: 'My Trip',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
