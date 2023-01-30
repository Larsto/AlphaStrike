import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

class CheckBoxSircle extends ConsumerStatefulWidget {
  CheckBoxSircle({super.key, required this.backroundColor});

  Color backroundColor;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CheckBoxSircleState();
}

class _CheckBoxSircleState extends ConsumerState<CheckBoxSircle> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: () {
          setState(() {
            isChecked = !isChecked;
          });
        },
        child: Padding(
          padding: EdgeInsets.only(right: AppMetrics.paddingTiny),
          child: Container(
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.backroundColor,
                border: Border.all(color: AppColors.black)),
            child: isChecked
                ? Icon(
                    Icons.check,
                    size: 15.0,
                    color: AppColors.black,
                  )
                : Icon(
                    Icons.check_box_outline_blank,
                    size: 15.0,
                    color: widget.backroundColor,
                  ),
          ),
        ),
      ),
    );
  }
}
