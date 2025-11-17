import 'package:alpha_strike/src/ui/components/mech_list_card.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/mech_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

class MechList extends ConsumerWidget {
  const MechList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Mech> formattedMechs = ref.watch(mechsProvider).mechs;
    bool isLoading = ref.watch(mechsProvider).isLoading;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
          centerTitle: true,
          title: Text('MECH DATABASE',
              style: Theme.of(context).appBarTheme.titleTextStyle)),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: AppMetrics.paddingTiny,
                  vertical: AppMetrics.paddingSmall),
              child: TextField(
                style: TextStyle(color: AppColors.lightGray),
                decoration: InputDecoration(
                  hintText: 'SEARCH UNIT BY DESIGNATION...',
                  prefixIcon: Icon(Icons.search, color: AppColors.techBlue),
                  suffixIcon:
                      Icon(Icons.filter_list, color: AppColors.mediumGray),
                ),
                onChanged: (text) async {
                  await ref.read(mechsProvider.notifier).filterMechs(text);
                },
              ),
            ),
            isLoading
                ? CircularProgressIndicator(color: AppColors.techBlue)
                : Expanded(
                    child: Container(
                      color: AppColors.backgroundDark,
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
