import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/models/mech.dart';

class CheckBoxSircle extends ConsumerStatefulWidget {
  CheckBoxSircle(
      {super.key,
      required this.backroundColor,
      required this.isChecked,
      required this.onTap});

  Color backroundColor;
  bool isChecked;
  final VoidCallback onTap;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CheckBoxSircleState();
}

class _CheckBoxSircleState extends ConsumerState<CheckBoxSircle> {
  @override
  Widget build(BuildContext context) {
    List<Mech> mechs = ref.watch(favoriteMechsProvider);

    return Center(
      child: InkWell(
        onTap: (() {
          setState(() {
            widget.isChecked = !widget.isChecked;
          });
        }), //widget.onTap,
        child: Padding(
          padding: EdgeInsets.only(right: AppMetrics.paddingTiny),
          child: Container(
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.backroundColor,
                border: Border.all(color: AppColors.black)),
            child: widget.isChecked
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
