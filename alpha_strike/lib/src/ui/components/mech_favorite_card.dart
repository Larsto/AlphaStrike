import 'package:alpha_strike/src/models/mech.dart';
import 'package:alpha_strike/src/ui/views/mech_card_screen.dart';
import 'package:flutter/material.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/providers/favorite_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';

class MechFavoriteCard extends ConsumerWidget {
  const MechFavoriteCard({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
              builder: (context) => MechCardScreen(id: mech.id.toString())),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: AppMetrics.paddingMedium,
            vertical: AppMetrics.paddingTiny),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
            color: AppColors.cardBackground,
            border: Border.all(color: AppColors.techCyan, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: AppColors.techCyan.withOpacity(0.2),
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
                    borderRadius:
                        BorderRadius.circular(AppMetrics.paddingSmall),
                    border: Border.all(color: AppColors.primaryLight, width: 1),
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(AppMetrics.paddingSmall),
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
                            color: AppColors.techCyan,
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
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.techGreen.withOpacity(0.2),
                                  border: Border.all(
                                      color: AppColors.techGreen, width: 1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'PV: ${mech.pointValue}',
                                  style: TextStyle(
                                    color: AppColors.techGreen,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.accentYellow.withOpacity(0.2),
                                  border: Border.all(
                                      color: AppColors.accentYellow, width: 1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'SKILL: ${mech.skill}',
                                  style: TextStyle(
                                    color: AppColors.accentYellow,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.accentRed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.accentRed, width: 1),
                  ),
                  child: IconButton(
                    onPressed: () {
                      ref.read(favoritesProvider.notifier).removeMech(mech);
                      Fluttertoast.showToast(
                          msg: "UNIT REMOVED FROM LANCE",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: AppColors.primaryDark,
                          textColor: AppColors.accentRed,
                          fontSize: 14.0);
                    },
                    icon: Icon(
                      Icons.delete_outline,
                      size: 28,
                      color: AppColors.accentRed,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
