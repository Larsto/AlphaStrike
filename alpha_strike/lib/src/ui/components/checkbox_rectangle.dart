import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
            decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: backroundColor,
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
                      number.toString(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  )),
      ),
    );
  }
}
