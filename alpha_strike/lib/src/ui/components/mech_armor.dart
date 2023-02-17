import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/ui/components/checkbox_circle.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';

class MechArmor extends ConsumerWidget {
  const MechArmor({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int armor = int.parse(mech.armor.toString());
    int armorDamage = int.parse(mech.armorDamage.toString());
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
                  for (int i = 0; i < armorDamage; i++)
                    CheckBoxSircle(
                      backroundColor: AppColors.red,
                      icon: Icon(
                        Icons.check,
                        size: 15.0,
                        color: AppColors.black,
                      ),
                      onTap: () {
                        ref.read(favoritesProvider.notifier).changeArmorDamage(
                            mech.id.toString(), armorDamage - 1);
                      },
                    ),
                  for (int i = 0; i < armor - armorDamage; i++)
                    CheckBoxSircle(
                      backroundColor: AppColors.red,
                      icon: Icon(
                        Icons.check_box_outline_blank,
                        size: 15.0,
                        color: AppColors.red,
                      ),
                      onTap: () {
                        ref.read(favoritesProvider.notifier).changeArmorDamage(
                            mech.id.toString(), armorDamage + 1);
                      },
                    ),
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
                  for (int i = 0; i < structureDamage; i++)
                    CheckBoxSircle(
                      backroundColor: AppColors.primaryColor,
                      icon: Icon(
                        Icons.check,
                        size: 15.0,
                        color: AppColors.black,
                      ),
                      onTap: () {
                        ref
                            .read(favoritesProvider.notifier)
                            .changeStructureDamage(
                                mech.id.toString(), structureDamage - 1);
                      },
                    ),
                  for (int i = 0; i < structure - structureDamage; i++)
                    CheckBoxSircle(
                        backroundColor: AppColors.primaryColor,
                        icon: Icon(
                          Icons.check_box_outline_blank,
                          size: 15.0,
                          color: AppColors.primaryColor,
                        ),
                        onTap: () {
                          ref
                              .read(favoritesProvider.notifier)
                              .changeStructureDamage(
                                  mech.id.toString(), structureDamage + 1);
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
