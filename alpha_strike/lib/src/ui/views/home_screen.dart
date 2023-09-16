import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/components/mech_favorite_card.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';
import 'package:alpha_strike/src/providers/mech_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Mech> mechs = ref.watch(favoritesProvider).mechs;
    int points = ref.watch(favoritesProvider).points;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          title,
          style: headline1,
        ),
        backgroundColor: AppColors.smoke,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
                child: Text(
              'Points: $points',
              style: headline2,
            )),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                  color: AppColors.silver,
                  padding: EdgeInsets.only(top: AppMetrics.paddingBig),
                  child: mechs.isNotEmpty
                      ? ListView.builder(
                          shrinkWrap: true,
                          itemCount: mechs.length,
                          itemBuilder: (BuildContext context, index) {
                            Mech mech = mechs[index];

                            return MechFavoriteCard(
                              mech: mech,
                            );
                          },
                        )
                      : Center(
                          child: Text(
                          'Press + to add mechs',
                          style: mechName,
                        ))),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: (() => context.go('/mechs')),
        backgroundColor: AppColors.smoke,
        child: const Icon(Icons.add),
      ),
    );
  }
}
