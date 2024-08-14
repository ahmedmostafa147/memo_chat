import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/screen/New%20Chat%20Screen/chat_screen.dart';

import '../../Widget/nav_bar.dart';
import '../../screen/Auth/login_screen.dart';
import '../../screen/Auth/register_screen.dart';
import '../../screen/Home/home.dart';
import '../../screen/Write Notes screen/write_notes_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const NavBar();
      },
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/allChats',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/chatName',
      builder: (context, state) => const ChatNameScreen(),
    ),
    GoRoute(
      path: '/chat/:chatName',
      builder: (context, state) {
        final chatName = state.pathParameters['chatName']!;
        return WriteNotesScreen(chatName: chatName);
      },
    ),
  ],
);
