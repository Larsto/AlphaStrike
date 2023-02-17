import 'dart:convert';

import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/components/mech_favorite_card.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Mech> mechs = ref.watch(favoritesProvider).mechs;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            icon: const Icon(
              Icons.add,
              color: Colors.white,
            ),
            onPressed: () => context.go('/mechs')),
        title: Text(title),
        actions: const <Widget>[
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(child: Text('Points: 0')),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: AppColors.primaryColor,
                padding: EdgeInsets.only(top: AppMetrics.paddingBig),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: mechs.length,
                  itemBuilder: (BuildContext context, index) {
                    Mech mech = mechs[index];
                    return MechFavoriteCard(
                      mech: mech,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
