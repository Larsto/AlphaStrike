import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CheckBoxRectangle extends ConsumerStatefulWidget {
  CheckBoxRectangle(
      {super.key, required this.backroundColor, required this.number});

  Color backroundColor;
  int number;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CheckBoxRectangleState();
}

class _CheckBoxRectangleState extends ConsumerState<CheckBoxRectangle> {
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
        child: Container(
            decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: widget.backroundColor,
                border: Border.all(color: AppColors.black)),
            child: isChecked
                ? Icon(
                    Icons.check,
                    size: 16.0,
                    color: AppColors.black,
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      widget.number.toString(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  )),
      ),
    );
  }
}
