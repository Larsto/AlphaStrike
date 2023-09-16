import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:alpha_strike/src/ui/themes/styles.dart';

class MechListCard extends ConsumerWidget {
  const MechListCard({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppMetrics.paddingMedium,
          vertical: AppMetrics.paddingTiny),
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
          height: AppMetrics.heightBig,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: const Alignment(.1, 1),
              colors: <Color>[AppColors.silver, AppColors.swoke],
              tileMode: TileMode.mirror,
            ),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: AppMetrics.widthBig,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppMetrics.paddingSmall),
                ),
                child: Image.network(
                  mech.image.toString(),
                  errorBuilder: (BuildContext context, Object exception,
                      StackTrace? stackTrace) {
                    return const Image(
                      image: AssetImage('data/commando.png'),
                    );
                  },
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: <Widget>[
                      Text("${mech.unit} (${mech.pointValue})",
                          style: cardHeader),
                      SizedBox(height: AppMetrics.paddingSmall),
                      Text(
                        mech.mechVariant.toString(),
                        style: statValue,
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  ref.read(favoritesProvider.notifier).addMech(mech);
                  Fluttertoast.showToast(
                      msg: "Mech added",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      timeInSecForIosWeb: 1,
                      backgroundColor: AppColors.black,
                      textColor: Colors.white,
                      fontSize: 16.0);
                },
                child: Icon(
                  Icons.add,
                  size: AppMetrics.paddingBig,
                  color: AppColors.red,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
