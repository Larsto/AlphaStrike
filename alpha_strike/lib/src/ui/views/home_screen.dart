import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/components/mech_favorite_card.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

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
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        actions: <Widget>[
          Container(
            margin: const EdgeInsets.all(8.0),
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: AppColors.primaryDark,
              border: Border.all(color: AppColors.techBlue, width: 1.5),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text(
                'PV: $points',
                style: TextStyle(
                  color: AppColors.techBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: Container(
                  color: AppColors.backgroundDark,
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
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_circle_outline,
                                size: 64,
                                color: AppColors.mediumGray,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'NO UNITS DEPLOYED',
                                style: TextStyle(
                                  color: AppColors.mediumGray,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Press + to add mechs to your lance',
                                style: TextStyle(
                                  color: AppColors.mediumGray,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        )),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: (() => context.go('/mechs')),
        child: const Icon(Icons.add),
      ),
    );
  }
}
