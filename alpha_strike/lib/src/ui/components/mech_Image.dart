import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

class MechImage extends ConsumerWidget {
  const MechImage({super.key, required this.mech});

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
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          color: AppColors.transparentColor,
          child: Container(
            width: AppMetrics.heightHuge,
            height: AppMetrics.heightHuge,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppMetrics.paddingSmall),
            ),
            child: Image.network(
              mech.image.toString(),
              errorBuilder: (BuildContext context, Object exception,
                  StackTrace? stackTrace) {
                return const Image(
                  image: AssetImage('data/commando.png'),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
