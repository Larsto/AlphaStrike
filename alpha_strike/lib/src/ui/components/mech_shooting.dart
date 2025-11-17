import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';

class MechShooting extends ConsumerStatefulWidget {
  const MechShooting({super.key, required this.mech});

  final Mech mech;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MechShootingState();
}

heat(int heat) {
  switch (heat) {
    case 1:
      return 1;
    case 2:
      return 2;
    case 3:
      return 3;
    case 4:
      return 4;
    default:
      return 0;
  }
}

fireControll(int heat) {
  switch (heat) {
    case 1:
      return 2;
    case 2:
      return 4;
    case 3:
      return 6;
    case 4:
      return 8;
    default:
      return 0;
  }
}

weapons(int heat) {
  switch (heat) {
    case 1:
      return 1;
    case 2:
      return 2;
    case 3:
      return 3;
    case 4:
      return 4;
    default:
      return 0;
  }
}

int short = 0;
int medium = 2;
int long = 4;

class _MechShootingState extends ConsumerState<MechShooting> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppMetrics.paddingTiny),
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
          color: AppColors.cardBackground,
          border: Border.all(color: AppColors.techGreen, width: 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          child: Column(children: [
            Container(
              color: AppColors.primaryMedium,
              padding: EdgeInsets.all(AppMetrics.paddingTiny),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'S(+${short + heat(int.parse(widget.mech.heat.toString())) + fireControll(int.parse(widget.mech.fireControl.toString()))})',
                    style: TextStyle(
                      color: AppColors.techGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'M(+${medium + heat(int.parse(widget.mech.heat.toString())) + fireControll(int.parse(widget.mech.fireControl.toString()))})',
                    style: TextStyle(
                      color: AppColors.techGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'L(+${long + heat(int.parse(widget.mech.heat.toString())) + fireControll(int.parse(widget.mech.fireControl.toString()))})',
                    style: TextStyle(
                      color: AppColors.techGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: AppMetrics.paddingSmall),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: AppMetrics.paddingSmall),
                    child: Text(
                      int.parse(widget.mech.damageShort.toString()) -
                                  weapons(int.parse(
                                      widget.mech.weapons.toString())) <
                              0
                          ? '0'
                          : '${int.parse(widget.mech.damageShort.toString()) - weapons(int.parse(widget.mech.weapons.toString()))}',
                      style: TextStyle(
                        color: AppColors.lightGray,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    int.parse(widget.mech.damageMedium.toString()) -
                                weapons(
                                    int.parse(widget.mech.weapons.toString())) <
                            0
                        ? '0'
                        : '${int.parse(widget.mech.damageMedium.toString()) - weapons(int.parse(widget.mech.weapons.toString()))}',
                    style: TextStyle(
                      color: AppColors.lightGray,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: AppMetrics.paddingSmall),
                    child: Text(
                      int.parse(widget.mech.damageLong.toString()) -
                                  weapons(int.parse(
                                      widget.mech.weapons.toString())) <
                              0
                          ? '0'
                          : '${int.parse(widget.mech.damageLong.toString()) - weapons(int.parse(widget.mech.weapons.toString()))}',
                      style: TextStyle(
                        color: AppColors.lightGray,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }
}
