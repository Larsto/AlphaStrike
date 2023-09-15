import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

class MechShooting extends ConsumerWidget {
  const MechShooting({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.symmetric(
          vertical: AppMetrics.paddingTiny),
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
            Container(
              color: AppColors.smoke,
              padding: EdgeInsets.all(AppMetrics.paddingTiny),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'S(+0)',
                    style: statWihte,
                  ),
                  Text(
                    'M(+2)',
                    style: statWihte,
                  ),
                  Text(
                    'L(+4)',
                    style: statWihte,
                  )
                ],
              ),
            ),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: AppMetrics.paddingSmall),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: AppMetrics.paddingSmall),
                    child: Text(
                      mech.damageShort.toString(),
                      style: statValue,
                    ),
                  ),
                  Text(
                    mech.damageMedium.toString(),
                    style: statValue,
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: AppMetrics.paddingSmall),
                    child: Text(
                      mech.damageLong.toString(),
                      style: statValue,
                    ),
                  )
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }
}
