import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/components/mech_stats.dart';
import 'package:alpha_strike/src/ui/components/mech_shooting.dart';
import 'package:alpha_strike/src/ui/components/heat_scale.dart';
import 'package:alpha_strike/src/ui/components/mech_armor.dart';
import 'package:alpha_strike/src/ui/components/specials.dart';
import 'package:alpha_strike/src/ui/components/critical_hits.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

class MechCardScreen extends ConsumerWidget {
  const MechCardScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mech = ref
        .watch(favoritesProvider)
        .mechs
        .where((element) => element.id == id)
        .single;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.smoke,
        centerTitle: true,
        title: Text(
          mech.unit.toString(),
          style: headline1,
        ),
      ),
      body: SafeArea(
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(mech.image.toString()),
              onError: (exception, stackTrace) {
                const Image(
                  image: AssetImage('data/commando.png'),
                );
              },
              fit: BoxFit.scaleDown,
            ),
          ),
          child: SingleChildScrollView(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: AppMetrics.paddingBig,
                        vertical: AppMetrics.paddingMedium),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(mech.mechVariant.toString()),
                        Text(mech.pointValue.toString()),
                      ],
                    ),
                  ),
                  MechStats(
                    mech: mech,
                  ),
                  MechShooting(
                    mech: mech,
                  ),
                  HeatScale(
                    mech: mech,
                  ),
                  MechArmor(
                    mech: mech,
                  ),
                  Specials(
                    mech: mech,
                  ),
                  CriticalHits(
                    mech: mech,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
