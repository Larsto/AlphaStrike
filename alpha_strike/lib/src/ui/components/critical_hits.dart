import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/components/checkbox_circle.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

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
      padding: EdgeInsets.symmetric(vertical: AppMetrics.paddingTiny),
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
        ),
        foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
            border: Border.all(color: AppColors.black, width: 1.0)),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          color: AppColors.transparentColor,
          child: Column(children: [
            Text(
              'CRITICAL HITS',
              style: statName,
            ),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Row(children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: AppMetrics.paddingSmall,
                  ),
                  SizedBox(
                      height: AppMetrics.one,
                      child: Text(
                        'ENGINE',
                        style: statRed,
                      )),
                  SizedBox(
                      height: AppMetrics.one,
                      child: Text(
                        'FIRE CONTROL ',
                        style: statRed,
                      )),
                  SizedBox(
                      height: AppMetrics.one,
                      child: Text(
                        'MP',
                        style: statRed,
                      )),
                  SizedBox(
                      height: AppMetrics.one,
                      child: Text(
                        'WEAPONS ',
                        style: statRed,
                      )),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        Text(
                          ' +1 Heat/Firing Weapons',
                          style: statBlack,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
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
                          ],
                        ),
                        Text(
                          ' +2 To-Hit Each',
                          style: statBlack,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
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
                        Text(
                          ' 1/2 MV Each',
                          style: statBlack,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: AppMetrics.paddingTiny,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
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
                                      .changeCriticalWeapons(
                                          mech.id.toString(),
                                          i < weapons
                                              ? weapons - 1
                                              : weapons + 1);
                                },
                              )
                          ],
                        ),
                        Text(
                          ' -1 Damage Each',
                          style: statBlack,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}
