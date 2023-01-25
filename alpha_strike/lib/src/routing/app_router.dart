import 'package:alpha_strike/src/ui/views/home_screen.dart';
import 'package:alpha_strike/src/ui/views/mech_card_screen.dart';
import 'package:alpha_strike/src/ui/views/mech_list_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(
          title: 'Alpha Strike',
        ),
        routes: <RouteBase>[
          GoRoute(path: 'mechs', builder: (context, state) => const MechList()),
          GoRoute(path: 'card', builder: (context, state) => const MechCard()),
        ],
      ),
    ],
  );
});
