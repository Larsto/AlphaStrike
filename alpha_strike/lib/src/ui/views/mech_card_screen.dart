import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/mech_provider.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/components/mech_stats.dart';
import 'package:alpha_strike/src/ui/components/mech_shooting.dart';
import 'package:alpha_strike/src/ui/components/heat_scale.dart';
import 'package:alpha_strike/src/ui/components/mech_armor.dart';
import 'package:alpha_strike/src/ui/components/specials.dart';
import 'package:alpha_strike/src/ui/components/critical_hits.dart';

class MechCardScreen extends ConsumerWidget {
  const MechCardScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Mech> formattedMechs = ref.watch(mechsProvider).mechs;
    Mech mech = formattedMechs[id];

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
                  mech: mech,
                ),
                const MechShooting(),
                const HeatScale(),
                const MechArmor(),
                const Specials(),
                const CriticalHits(),
                ElevatedButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Go back to the Home screen'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
