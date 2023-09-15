import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

class CheckBoxSircle extends ConsumerWidget {
  const CheckBoxSircle({
    super.key,
    required this.backroundColor,
    required this.onTap,
    required this.icon,
  });

  final Color backroundColor;

  final VoidCallback onTap;
  final Icon icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.only(right: AppMetrics.paddingTiny),
          child: Container(
              width: AppMetrics.paddingMedium,
              height: AppMetrics.paddingMedium,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: backroundColor,
                  border: Border.all(color: AppColors.black, width: 2)),
              child: icon),
        ),
      ),
    );
  }
}
