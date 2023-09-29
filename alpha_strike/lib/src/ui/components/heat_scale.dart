import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/components/checkbox_rectangle.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

class HeatScale extends ConsumerWidget {
  const HeatScale({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int mechHeat = int.parse(mech.heat.toString());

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
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      'OV: ',
                      style: statName,
                    ),
                    Text(
                      mech.overheatValue.toString(),
                      style: statValue,
                    )
                  ],
                ),
                Container(
                    padding: EdgeInsets.all(AppMetrics.paddingTiny),
                    color: mech.heat == '4' ? AppColors.yellow : AppColors.smoke,
                    child: Text(mech.heat == '4' ? 'SHUT DOWN' : 'HEAT SCALE',
                        style: mech.heat == '4' ? statHeat : statWihte)),
                Row(
                  children: [
                    for (int i = 0; i < 4; i++)
                      CheckBoxRectangle(
                        backroundColor: AppColors.red,
                        number: i + 1,
                        isChecked: i < mechHeat,
                        onTap: () {
                          ref.read(favoritesProvider.notifier).changeHeat(
                              mech.id.toString(),
                              i < mechHeat ? mechHeat - 1 : mechHeat + 1);
                        },
                      )
                  ],
                )
              ],
            ),
          ]),
        ),
      ),
    );
  }
}
