import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';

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
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
          color: AppColors.cardBackground,
          border: Border.all(color: AppColors.techBlue, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.techBlue.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          height: AppMetrics.heightBig,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                AppColors.primaryDark,
                AppColors.cardBackground,
              ],
              stops: const [0.0, 0.7],
            ),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: AppMetrics.widthBig,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppMetrics.paddingSmall),
                  border: Border.all(color: AppColors.primaryLight, width: 1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppMetrics.paddingSmall),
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
              ),
              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        mech.unit?.toUpperCase() ?? 'UNKNOWN',
                        style: TextStyle(
                          color: AppColors.techBlue,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.0,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        mech.mechVariant.toString(),
                        style: TextStyle(
                          color: AppColors.lightGray,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.accentOrange.withOpacity(0.2),
                          border: Border.all(
                              color: AppColors.accentOrange, width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'PV: ${mech.pointValue}',
                          style: TextStyle(
                            color: AppColors.accentOrange,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.accentOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.accentOrange, width: 1),
                ),
                child: IconButton(
                  onPressed: () {
                    ref.read(favoritesProvider.notifier).addMech(mech);
                    Fluttertoast.showToast(
                        msg: "UNIT ADDED TO LANCE",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        timeInSecForIosWeb: 1,
                        backgroundColor: AppColors.primaryDark,
                        textColor: AppColors.techBlue,
                        fontSize: 14.0);
                  },
                  icon: Icon(
                    Icons.add_circle_outline,
                    size: 28,
                    color: AppColors.accentOrange,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
