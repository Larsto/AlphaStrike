import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/providers/mech_provider.dart';
import 'package:alpha_strike/src/ui/components/mech_favorite_card.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Mech> formattedMechs = ref.watch(mechsProvider).mechs;
    bool isLoading = ref.watch(favoritesProvider).isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Column(
          children: [
            isLoading
                ? const CircularProgressIndicator()
                : Expanded(
                    child: Container(
                      color: AppColors.primaryColor,
                      padding: EdgeInsets.only(top: AppMetrics.paddingBig),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: formattedMechs.length,
                        itemBuilder: (BuildContext context, index) {
                          Mech mech = formattedMechs[index];
                          return MechFavoriteCard(
                            mech: mech,
                            id: index
                          );
                        },
                      ),
                    ),
                  ),
          ],
        ),
      ),
  /*     floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/mechs'),
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), */
    );
  }
}
