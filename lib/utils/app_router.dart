import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/Widget/nav_bar.dart';
import 'package:memo_chat/screen/chat_screen.dart';
import 'package:memo_chat/screen/create_chat_screen.dart';
import 'package:memo_chat/screen/home.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const NavBar();
        }),
    GoRoute(
      path: '/home',
      builder: (BuildContext context, GoRouterState state) =>
          const HomeScreen(),
    ),
    GoRoute(
      path: '/create',
      builder: (BuildContext context, GoRouterState state) =>
          const ChatNameScreen(),
    ),
    GoRoute(
      path: '/chat',
      builder: (BuildContext context, GoRouterState state) => ChatNotesScreen(
        nameChat: '',
      ),
    ),
  ],
);
