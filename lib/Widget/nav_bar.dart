import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:memo_chat/core/constant/all_images.dart';
import 'package:memo_chat/core/theme/colors.dart';
import '../screen/Menu%20Screen/menu_screen.dart';
import '../screen/Search%20Screen/search_screen.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../screen/Home/home.dart';

class NavBar extends StatefulWidget {
  const NavBar({
    super.key,
  });

  @override
  _NavBarState createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  late PersistentTabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);
  }

  List<Widget> _buildScreens() {
    return [const HomeScreen(), const MenuScreen(), const SearchScreen()];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(
          Assets.imagesSvgsNotesSvgrepoCom,
          width: 20.w,
          height: 20.h,
          color: ColorsManger.onPrimaryColor,
        ),
        title: "Chats",
        activeColorPrimary: ColorsManger.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(
          Assets.imagesSvgsMenuDotsSquareSvgrepoCom,
          width: 20.w,
          height: 20.h,
          color: ColorsManger.onPrimaryColor,
        ),
        title: "Menu",
        activeColorPrimary: ColorsManger.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: SvgPicture.asset(
          Assets.imagesSvgsSearchSvgrepoCom,
          width: 20.w,
          height: 20.h,
          color: ColorsManger.onPrimaryColor,
        ),
        title: "Search",
        activeColorPrimary: ColorsManger.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      handleAndroidBackButtonPress: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      resizeToAvoidBottomInset: true,
      stateManagement: true,
      navBarHeight: 70.0,
      decoration: NavBarDecoration(
        borderRadius: BorderRadius.circular(10.0),
        colorBehindNavBar: Theme.of(context).scaffoldBackgroundColor,
      ),
      navBarStyle: NavBarStyle.style1,
    );
  }
}
