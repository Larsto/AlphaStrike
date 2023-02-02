import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/ui/components/checkbox_circle.dart';

class MechArmor extends ConsumerWidget {
  const MechArmor({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int armor = int.parse(mech.armor.toString());
    int armodDamage = int.parse(mech.armorDamage.toString());
    int structure = int.parse(mech.structure.toString());
    int structureDamage = int.parse(mech.structureDamage.toString());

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
              children: [
                const Text('A: '),
                Row(children: [
                  for (int i = 0; i < armor; i++)
                    // ignore: unrelated_type_equality_checks
                    CheckBoxSircle(
                      backroundColor: AppColors.red,
                      isChecked: i < armodDamage,
                    )
                ])
              ],
            ),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Row(
              children: [
                const Text('S: '),
                Row(children: [
                  for (int i = 0; i < structure; i++)
                    CheckBoxSircle(
                      backroundColor: AppColors.primaryColor,
                      isChecked: i < structureDamage,
                    )
                ])
              ],
            )
          ]),
        ),
      ),
    );
  }
}
