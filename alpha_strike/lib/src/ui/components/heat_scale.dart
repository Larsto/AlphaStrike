import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/components/checkbox_rectangle.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';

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
          color: AppColors.cardBackground,
          border: Border.all(color: AppColors.accentOrange, width: 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      'OV: ',
                      style: TextStyle(
                        color: AppColors.lightGray,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      mech.overheatValue.toString(),
                      style: TextStyle(
                        color: AppColors.accentOrange,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
                Container(
                    padding: EdgeInsets.all(AppMetrics.paddingTiny),
                    decoration: BoxDecoration(
                      color: mech.heat == '4'
                          ? AppColors.accentRed
                          : AppColors.primaryMedium,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      mech.heat == '4' ? 'SHUT DOWN' : 'HEAT SCALE',
                      style: TextStyle(
                        color: mech.heat == '4'
                            ? AppColors.white
                            : AppColors.accentOrange,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    )),
                Row(
                  children: [
                    for (int i = 0; i < 4; i++)
                      CheckBoxRectangle(
                        backroundColor: AppColors.accentOrange,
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
