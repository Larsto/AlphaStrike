import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/components/checkbox_circle.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';

class CriticalHits extends ConsumerWidget {
  const CriticalHits({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int engine = int.parse(mech.engine.toString());
    int fireControl = int.parse(mech.fireControl.toString());
    int mp = int.parse(mech.mp.toString());
    int weapons = int.parse(mech.weapons.toString());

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
          color: AppColors.transparentColor,
          child: Column(children: [
            const Text('CRITICAL HITS'),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: 2.0),
                      child: Text('ENGINE'),
                    ),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    const Text('FIRE CONTROL'),
                    SizedBox(
                      height: AppMetrics.paddingSmall,
                    ),
                    const Text('MP'),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 2.0),
                      child: Text('WEAPONS'),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        for (int i = 0; i < 1; i++)
                          CheckBoxSircle(
                            backroundColor: AppColors.primaryColor,
                            icon: i < engine
                                ? Icon(
                                    Icons.check,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.black,
                                  )
                                : Icon(
                                    Icons.check_box_outline_blank,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.primaryColor,
                                  ),
                            onTap: () {
                              ref
                                  .read(favoritesProvider.notifier)
                                  .changeCriticalEngine(mech.id.toString(),
                                      i < engine ? engine - 1 : engine + 1);
                            },
                          ),
                      ],
                    ),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    Row(
                      children: [
                        for (int i = 0; i < 4; i++)
                          CheckBoxSircle(
                            backroundColor: AppColors.primaryColor,
                            icon: i < fireControl
                                ? Icon(
                                    Icons.check,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.black,
                                  )
                                : Icon(
                                    Icons.check_box_outline_blank,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.primaryColor,
                                  ),
                            onTap: () {
                              ref
                                  .read(favoritesProvider.notifier)
                                  .changeCriticalFireControl(
                                      mech.id.toString(),
                                      i < fireControl
                                          ? fireControl - 1
                                          : fireControl + 1);
                            },
                          ),
                      ],
                    ),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    Row(
                      children: [
                        for (int i = 0; i < 4; i++)
                          CheckBoxSircle(
                            backroundColor: AppColors.primaryColor,
                            icon: i < mp
                                ? Icon(
                                    Icons.check,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.black,
                                  )
                                : Icon(
                                    Icons.check_box_outline_blank,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.primaryColor,
                                  ),
                            onTap: () {
                              ref
                                  .read(favoritesProvider.notifier)
                                  .changeCriticalMp(mech.id.toString(),
                                      i < mp ? mp - 1 : mp + 1);
                            },
                          ),
                      ],
                    ),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    Row(
                      children: [
                        for (int i = 0; i < 4; i++)
                          CheckBoxSircle(
                            backroundColor: AppColors.primaryColor,
                            icon: i < weapons
                                ? Icon(
                                    Icons.check,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.black,
                                  )
                                : Icon(
                                    Icons.check_box_outline_blank,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.primaryColor,
                                  ),
                            onTap: () {
                              ref
                                  .read(favoritesProvider.notifier)
                                  .changeCriticalWeapons(mech.id.toString(),
                                      i < weapons ? weapons - 1 : weapons + 1);
                            },
                          ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: 2.0),
                      child: Text('+1 Heat/Firing'),
                    ),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    const Text('+2 To-Hit Each'),
                    SizedBox(
                      height: AppMetrics.paddingSmall,
                    ),
                    const Text('1/2 MV Each'),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 2.0),
                      child: Text('-1 Damage Each'),
                    ),
                  ],
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}
