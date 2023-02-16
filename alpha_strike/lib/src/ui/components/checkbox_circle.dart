import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

class CheckBoxSircle extends ConsumerStatefulWidget {
  CheckBoxSircle(
      {super.key,
      required this.backroundColor,
      required this.onTap,
      required this.icon});

  Color backroundColor;

  final VoidCallback onTap;
  final Icon icon;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CheckBoxSircleState();
}

class _CheckBoxSircleState extends ConsumerState<CheckBoxSircle> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: widget.onTap,
        child: Padding(
          padding: EdgeInsets.only(right: AppMetrics.paddingTiny),
          child: Container(
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.backroundColor,
                border: Border.all(color: AppColors.black)),
            child: widget.icon
          ),
        ),
      ),
    );
  }
}
