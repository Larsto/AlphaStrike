import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/mech_provider.dart';

class MechStats extends ConsumerWidget {
  const MechStats({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Mech> formattedMechs = ref.watch(mechsProvider).mechs;
    Mech mech = formattedMechs[id];

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppMetrics.paddingMedium,
          vertical: AppMetrics.paddingTiny),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
        ),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          color: AppColors.primaryColor,
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Stats(
                  name: 'TP: ',
                  stat: mech.type.toString(),
                ),
                Stats(
                  name: 'SZ: ',
                  stat: mech.size.toString(),
                ),
                Stats(
                  name: 'TMM: ',
                  stat: mech.tmm.toString(),
                ),
                Stats(
                  name: 'MV: ',
                  stat: mech.movement.toString(),
                ),
              ],
            ),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Stats(
                  name: 'ROLE: ',
                  stat: mech.movement.toString(),
                ),
                Stats(
                  name: 'Skill:',
                  stat: mech.skill.toString(),
                )
              ],
            )
          ]),
        ),
      ),
    );
  }
}

class Stats extends StatelessWidget {
  const Stats({Key? key, required this.name, required this.stat})
      : super(key: key);

  final String name;
  final String stat;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [Text(name), Text(stat)],
    );
  }
}
