import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

class CheckBoxRectangle extends ConsumerWidget {
  const CheckBoxRectangle(
      {super.key,
      required this.backroundColor,
      required this.number,
      required this.isChecked,
      required this.onTap});

  final Color backroundColor;
  final int number;
  final bool isChecked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: InkWell(
        onTap: onTap,
        child: Container(
            width: AppMetrics.paddingBig,
            height: AppMetrics.paddingBig,
            decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: backroundColor,
                border: Border.all(color: AppColors.black, width: 2)),
            child: isChecked
                ? Icon(
                    Icons.check,
                    size: AppMetrics.paddingMedium,
                    color: AppColors.primaryColor,
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Center(
                      child: Text(
                        number.toString(),
                        style: statWihte,
                      ),
                    ),
                  )),
      ),
    );
  }
}
