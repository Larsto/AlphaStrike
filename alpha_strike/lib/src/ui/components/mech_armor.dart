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
      padding: EdgeInsets.symmetric(vertical: AppMetrics.paddingTiny),
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
          color: AppColors.cardBackground,
          border: Border.all(color: AppColors.techBlue, width: 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          child: Column(children: [
            Row(
              children: [
                Text(
                  'A: ',
                  style: TextStyle(
                    color: AppColors.techBlue,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    for (int i = 0; i < armor; i++)
                      CheckBoxSircle(
                        backroundColor: AppColors.techBlue,
                        icon: i < armorDamage
                            ? Icon(
                                Icons.check,
                                size: AppMetrics.radiusMedium,
                                color: AppColors.black,
                              )
                            : Icon(
                                Icons.check_box_outline_blank,
                                size: AppMetrics.radiusMedium,
                                color: AppColors.techBlue,
                              ),
                        onTap: () {
                          structureDamage > 0
                              ? null
                              : ref
                                  .read(favoritesProvider.notifier)
                                  .changeArmorDamage(
                                      mech.id.toString(),
                                      i < armorDamage
                                          ? armorDamage - 1
                                          : armorDamage + 1);
                        },
                      ),
                  ],
                )
              ],
            ),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Row(
              children: [
                Text(
                  'S: ',
                  style: TextStyle(
                    color: AppColors.accentRed,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    for (int i = 0; i < structure; i++)
                      CheckBoxSircle(
                        backroundColor: AppColors.accentRed,
                        icon: i < structureDamage
                            ? Icon(
                                Icons.check,
                                size: AppMetrics.radiusMedium,
                                color: AppColors.white,
                              )
                            : Icon(
                                Icons.check_box_outline_blank,
                                size: AppMetrics.radiusMedium,
                                color: AppColors.accentRed,
                              ),
                        onTap: () {
                          armor <= armorDamage
                              ? ref
                                  .read(favoritesProvider.notifier)
                                  .changeStructureDamage(
                                      mech.id.toString(),
                                      i < structureDamage
                                          ? structureDamage - 1
                                          : structureDamage + 1)
                              : null;
                        },
                      ),
                  ],
                )
              ],
            )
          ]),
        ),
      ),
    );
  }
}
