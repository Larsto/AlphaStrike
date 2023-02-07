import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/ui/themes/metrics.dart';
import 'package:alpha_strike/src/ui/themes/colors.dart';
import 'package:alpha_strike/src/models/mech.dart';

class MechStats extends ConsumerStatefulWidget {
  const MechStats({super.key, required this.mech});
  final Mech mech;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MechStatsState();
}

class _MechStatsState extends ConsumerState<MechStats> {
  @override
  Widget build(BuildContext context) {
    Mech mech = widget.mech;
    String text = '';

    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppMetrics.paddingMedium,
          vertical: AppMetrics.paddingTiny),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
        ),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          color: AppColors.primaryColor,
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Stats(
                  name: 'TP: ',
                  stat: mech.type.toString(),
                ),
                Stats(
                  name: 'SZ: ',
                  stat: mech.size.toString(),
                ),
                Stats(
                  name: 'TMM: ',
                  stat: mech.tmm.toString(),
                ),
                Stats(
                  name: 'MV: ',
                  stat: mech.movement.toString(),
                ),
              ],
            ),
            SizedBox(
              height: AppMetrics.paddingTiny,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Stats(
                  name: 'ROLE: ',
                  stat: mech.role.toString(),
                ),
                Row(
                  children: [
                    const Text('Skill: '),
                    mech.skill == ''
                        ? Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: AppMetrics.paddingTiny),
                            child: GestureDetector(
                              onTap: () {
                                showDialog(
                                    context: context,
                                    builder: (_) => const AlertDialog(
                                        title: Text('Pilot Skill'),
                                        content: TextField(
                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            border: OutlineInputBorder(),
                                            labelText: '',
                                          ),
                                        )));
                              },
                              child: const Icon(
                                Icons.edit,
                                size: 20,
                              ),
                            ),
                          )
                        : Padding(
                            padding:
                                EdgeInsets.only(right: AppMetrics.paddingTiny),
                            child: const Text('1'),
                          )
                  ],
                )
              ],
            )
          ]),
        ),
      ),
    );
  }
}

class Stats extends StatelessWidget {
  const Stats({Key? key, required this.name, required this.stat})
      : super(key: key);

  final String name;
  final String stat;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [Text(name), Text(stat)],
    );
  }
}
