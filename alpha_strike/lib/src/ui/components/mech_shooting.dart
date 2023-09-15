import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';

class MechShooting extends ConsumerWidget {
  const MechShooting({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppMetrics.paddingMedium,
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
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('S(+0)'), Text('M(+2)'), Text('L(+4)')],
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
                  Text(mech.damageShort.toString()),
                  Text(mech.damageMedium.toString()),
                  Text(mech.damageLong.toString())
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }
}
