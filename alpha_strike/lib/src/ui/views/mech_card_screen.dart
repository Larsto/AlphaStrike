import 'package:alpha_strike/src/models/mech.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/components/mech_header.dart';
import 'package:alpha_strike/src/ui/components/mech_Image.dart';
import 'package:alpha_strike/src/ui/components/mech_stats.dart';
import 'package:alpha_strike/src/ui/components/mech_shooting.dart';
import 'package:alpha_strike/src/ui/components/heat_scale.dart';
import 'package:alpha_strike/src/ui/components/mech_armor.dart';
import 'package:alpha_strike/src/ui/components/specials.dart';
import 'package:alpha_strike/src/ui/components/critical_hits.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

class MechCardScreen extends ConsumerWidget {
  const MechCardScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mech = ref
        .watch(favoritesProvider)
        .mechs
        .where((element) => element.id == id)
        .single;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'MECH RECORD SHEET',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),
      body: Container(
        color: AppColors.backgroundDark,
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.all(AppMetrics.paddingMedium),
            height: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.backgroundDark,
              image: DecorationImage(
                image: NetworkImage(mech.image.toString()),
                onError: (exception, stackTrace) {
                  const Image(
                    image: AssetImage('data/commando.png'),
                  );
                },
                fit: BoxFit.scaleDown,
                opacity: 0.1,
              ),
            ),
            child: SingleChildScrollView(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MechHeader(
                          mech: mech,
                        ),
                        MechImage(mech: mech)
                      ],
                    ),
                    MechStats(
                      mech: mech,
                    ),
                    MechShooting(
                      mech: mech,
                    ),
                    HeatScale(
                      mech: mech,
                    ),
                    MechArmor(
                      mech: mech,
                    ),
                    Specials(
                      mech: mech,
                    ),
                    CriticalHits(
                      mech: mech,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
