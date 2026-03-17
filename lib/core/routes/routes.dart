import 'package:eng_dictionary_ai/presentation/pages/home_page.dart';
import 'package:eng_dictionary_ai/presentation/pages/hero_grid_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/hero-grid',
      builder: (context, state) => const HeroGridPage(),
    ),
  ],
);
