import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';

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
          color: AppColors.cardBackground,
          border: Border.all(color: AppColors.techBlue, width: 1.5),
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: AppMetrics.paddingMedium,
              vertical: AppMetrics.paddingSmall),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mech.unit?.toUpperCase() ?? 'UNKNOWN',
                    style: TextStyle(
                      color: AppColors.techBlue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    mech.mechVariant.toString(),
                    style: TextStyle(
                      color: AppColors.lightGray,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(
                    height: AppMetrics.paddingMedium,
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.accentOrange.withOpacity(0.2),
                      border:
                          Border.all(color: AppColors.accentOrange, width: 1.5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'PV: ${mech.pointValue}',
                      style: TextStyle(
                        color: AppColors.accentOrange,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
