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
      padding: EdgeInsets.symmetric(vertical: AppMetrics.paddingTiny),
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
          color: AppColors.cardBackground,
          border: Border.all(color: AppColors.accentRed, width: 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          child: Column(children: [
            Text(
              'CRITICAL HITS',
              style: TextStyle(
                color: AppColors.accentRed,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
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
                        style: TextStyle(
                          color: AppColors.accentRed,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  SizedBox(
                      height: AppMetrics.one,
                      child: Text(
                        'FIRE CONTROL ',
                        style: TextStyle(
                          color: AppColors.accentRed,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  SizedBox(
                      height: AppMetrics.one,
                      child: Text(
                        'MP',
                        style: TextStyle(
                          color: AppColors.accentRed,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  SizedBox(
                      height: AppMetrics.one,
                      child: Text(
                        'WEAPONS ',
                        style: TextStyle(
                          color: AppColors.accentRed,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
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
                            backroundColor: AppColors.accentYellow,
                            icon: i < engine
                                ? Icon(
                                    Icons.check,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.black,
                                  )
                                : Icon(
                                    Icons.check_box_outline_blank,
                                    size: AppMetrics.radiusMedium,
                                    color: AppColors.accentYellow,
                                  ),
                            onTap: () {
                              ref
                                  .read(favoritesProvider.notifier)
                                  .changeCriticalEngine(mech.id.toString(),
                                      i < engine ? engine - 1 : engine + 1);
                            },
                          ),
                        Expanded(
                          child: Text(
                            ' +1 Heat/Firing Weapons',
                            style: TextStyle(
                              color: AppColors.lightGray,
                              fontSize: 11,
                            ),
                          ),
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
                                    backroundColor: AppColors.accentYellow,
                                    icon: i < fireControl
                                        ? Icon(
                                            Icons.check,
                                            size: AppMetrics.radiusMedium,
                                            color: AppColors.black,
                                          )
                                        : Icon(
                                            Icons.check_box_outline_blank,
                                            size: AppMetrics.radiusMedium,
                                            color: AppColors.accentYellow,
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
                        Expanded(
                          child: Text(
                            ' +2 To-Hit Each',
                            style: TextStyle(
                              color: AppColors.lightGray,
                              fontSize: 11,
                            ),
                          ),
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
                                backroundColor: AppColors.accentYellow,
                                icon: i < mp
                                    ? Icon(
                                        Icons.check,
                                        size: AppMetrics.radiusMedium,
                                        color: AppColors.black,
                                      )
                                    : Icon(
                                        Icons.check_box_outline_blank,
                                        size: AppMetrics.radiusMedium,
                                        color: AppColors.accentYellow,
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
                        Expanded(
                          child: Text(
                            ' 1/2 MV Each',
                            style: TextStyle(
                              color: AppColors.lightGray,
                              fontSize: 11,
                            ),
                          ),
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
                                backroundColor: AppColors.accentYellow,
                                icon: i < weapons
                                    ? Icon(
                                        Icons.check,
                                        size: AppMetrics.radiusMedium,
                                        color: AppColors.black,
                                      )
                                    : Icon(
                                        Icons.check_box_outline_blank,
                                        size: AppMetrics.radiusMedium,
                                        color: AppColors.accentYellow,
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
                        Expanded(
                          child: Text(
                            ' -1 Damage Each',
                            style: TextStyle(
                              color: AppColors.lightGray,
                              fontSize: 11,
                            ),
                          ),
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
