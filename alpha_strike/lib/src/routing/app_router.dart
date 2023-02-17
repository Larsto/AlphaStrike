import 'package:alpha_strike/src/ui/views/home_screen.dart';
import 'package:alpha_strike/src/ui/views/mech_card_screen.dart';
import 'package:alpha_strike/src/ui/views/mech_list_screen.dart';
import 'package:flutter/material.dart';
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
        routes: [
          GoRoute(
              path: 'mechs',
              pageBuilder: (context, state) =>
                  const MaterialPage(child: MechList())),
/*           GoRoute(
              path: 'card/:index',
              pageBuilder: (context, state) {
                Mech mech = state.extra as Mech;
                return MaterialPage(
                    child: MechCardScreen(
                  mech: mech,
                  listIndex: state.params['index'].toString(),
                ));
              },), */
          GoRoute(
            path: 'card:id',
            pageBuilder: (context, state) {
              return MaterialPage(
                  child: MechCardScreen(
                id: state.params['id'].toString(),
              ));
            },
          )
        ],
      ),
    ],
  );
});
