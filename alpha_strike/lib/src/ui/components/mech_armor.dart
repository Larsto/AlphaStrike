import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/ui/components/checkbox_circle.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';

class MechArmor extends ConsumerWidget {
  const MechArmor({super.key, required this.mech, required this.index});

  final Mech mech;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int armor = int.parse(mech.armor.toString());
    int structure = int.parse(mech.structure.toString());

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
                    CheckBoxSircle(
                      backroundColor: AppColors.red,
                      isChecked: false,
                      onTap: () {},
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
                        isChecked: false,
                        onTap: () {
                           print('Tere');
                          ref.read(favoritesProvider.notifier).addDamage(mech);
                        }),
                ])
              ],
            )
          ]),
        ),
      ),
    );
  }
}
