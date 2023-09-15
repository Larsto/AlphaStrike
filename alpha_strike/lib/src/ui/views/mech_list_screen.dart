import 'package:alpha_strike/src/ui/components/mech_list_card.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/mech_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

class MechList extends ConsumerWidget {
  const MechList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Mech> formattedMechs = ref.watch(mechsProvider).mechs;
    bool isLoading = ref.watch(mechsProvider).isLoading;

    return Scaffold(
      backgroundColor: AppColors.silver,
      appBar: AppBar(
          backgroundColor: AppColors.smoke,
          centerTitle: true,
          title: Text('Mech List', style: headline1)),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: AppMetrics.paddingTiny,
                  vertical: AppMetrics.paddingSmall),
              child: TextField(
                style: statName,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintStyle: statName,
                  hintText: 'Enter a search term',
                  filled: true, //<-- SEE HERE
                  fillColor: AppColors.swoke,
                ),
                onChanged: (text) async {
                  // text here is the inputed text
                  await ref.read(mechsProvider.notifier).filterMechs(text);
                },
              ),
            ),
            isLoading
                ? const CircularProgressIndicator()
                : Expanded(
                    child: Container(
                      color: AppColors.silver,
                      padding: EdgeInsets.only(top: AppMetrics.paddingBig),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: formattedMechs.length,
                        itemBuilder: (BuildContext context, index) {
                          Mech mech = formattedMechs[index];
                          return MechListCard(
                            mech: mech,
                          );
                        },
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
