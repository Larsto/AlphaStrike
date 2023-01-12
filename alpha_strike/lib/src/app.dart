import 'package:alpha_strike/src/ui/views/home_screen.dart';
import 'package:alpha_strike/src/ui/views/mech_card_screen.dart';
import 'package:alpha_strike/src/ui/views/mech_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AlphaStrikeApp extends StatelessWidget {
  AlphaStrikeApp({super.key});

  final GoRouter _router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const HomeScreen(
            title: 'Alpha Strike',
          );
        },
        routes: <RouteBase>[
          GoRoute(
            path: 'mechs',
            builder: (BuildContext context, GoRouterState state) {
              return const MechList();
            },
          ),
          GoRoute(
            path: 'card',
            builder: (BuildContext context, GoRouterState state) {
              return const MechCard();
            },
          ),
        ],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Alpha Strike',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      routerConfig: _router,
    );
  }
}
