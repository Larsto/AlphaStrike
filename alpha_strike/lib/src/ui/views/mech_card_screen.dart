import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/components/mech_stats.dart';
import 'package:alpha_strike/src/ui/components/mech_shooting.dart';
import 'package:alpha_strike/src/ui/components/heat_scale.dart';
import 'package:alpha_strike/src/ui/components/mech_armor.dart';
import 'package:alpha_strike/src/ui/components/specials.dart';
import 'package:alpha_strike/src/ui/components/critical_hits.dart';

class MechCardScreen extends ConsumerWidget {
  const MechCardScreen({super.key, required this.mech, required this.listIndex});

  final Mech mech;
  final String listIndex;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int index = int.parse(listIndex);

    return Scaffold(
      appBar: AppBar(title: Text(mech.unit.toString())),
      body: SafeArea(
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
                  mech: mech, index: index,
                ),
                MechShooting(
                  mech: mech,
                ),
                HeatScale(
                  mech: mech,
                ),
                MechArmor(
                  mech: mech,
                  index: index,
                ),
                Specials(
                  mech: mech,
                ),
                CriticalHits(
                  mech: mech,
                  index: index,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
