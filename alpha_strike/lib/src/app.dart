import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/routing/app_router.dart';
import 'package:alpha_strike/src/ui/themes/themes.dart';

class AlphaStrikeApp extends ConsumerWidget {
  const AlphaStrikeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(goRouterProvider);
    return MaterialApp.router(
      title: 'Alpha Strike',
      theme: BattleTechTheme.darkTheme,
      routerConfig: goRouter,
    );
  }
}
