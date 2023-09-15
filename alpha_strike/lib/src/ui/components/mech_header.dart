import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

class MechHeader extends ConsumerWidget {
  const MechHeader({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          padding: EdgeInsets.symmetric(
              horizontal: AppMetrics.paddingMedium,
              vertical: AppMetrics.paddingSmall),
          color: AppColors.transparentColor,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mech.unit.toString(),
                    style: mechName,
                  ),
                  Text(
                    mech.mechVariant.toString(),
                    style: statName,
                  ),
                  SizedBox(
                    height: AppMetrics.paddingMedium,
                  ),
                  Text(
                    mech.pointValue.toString(),
                    style: mechPoints,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
