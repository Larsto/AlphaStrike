import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/components/checkbox_circle.dart';
import 'package:alpha_strike/src/models/mech.dart';

class CriticalHits extends ConsumerWidget {
  const CriticalHits({super.key, required this.mech, required this.index});

  final Mech mech;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
            const Text('CRITICAL HITS'),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Row(children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('ENGINE '),
                  SizedBox(
                    height: AppMetrics.paddingTiny,
                  ),
                  const Text('FIRE CONTROL '),
                  SizedBox(
                    height: AppMetrics.paddingTiny,
                  ),
                  const Text('MP '),
                  SizedBox(
                    height: AppMetrics.paddingTiny,
                  ),
                  const Text('WEAPONS '),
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
                          icon: Icon(
                            Icons.check_box_outline_blank,
                            size: 15.0,
                            color: AppColors.primaryColor,
                          ),
                          onTap: () {},
                        ),
                      const Text(' +1 Heat/Firing Weapons'),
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
                          icon: Icon(
                            Icons.check_box_outline_blank,
                            size: 15.0,
                            color: AppColors.primaryColor,
                          ),
                          onTap: () {},
                        ),
                      const Text(' +2 To-Hit Each'),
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
                          icon: Icon(
                            Icons.check_box_outline_blank,
                            size: 15.0,
                            color: AppColors.primaryColor,
                          ),
                          onTap: () {},
                        ),
                      const Text(' 1/2 MV Each'),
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
                          icon: Icon(
                            Icons.check_box_outline_blank,
                            size: 15.0,
                            color: AppColors.primaryColor,
                          ),
                          onTap: () {},
                        ),
                      const Text(' -1 Damage Each'),
                    ],
                  ),
                ],
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}
