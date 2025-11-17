import 'package:alpha_strike/src/providers/favorite_provider.dart';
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
    final TextEditingController textEditingController = TextEditingController();
    int movement = int.parse(mech.movement.toString());
    int stuff = 1;

    movementPenalty(int penalty) {
      for (int i = 0; penalty > i; i++) {
        setState(() {
          movement * .5;
        });
      }
      return movement;
    }

    return Container(
      padding: EdgeInsets.symmetric(vertical: AppMetrics.paddingTiny),
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppMetrics.radiusMedium),
          color: AppColors.cardBackground,
          border: Border.all(color: AppColors.techCyan, width: 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(AppMetrics.paddingSmall),
          child: Column(children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: (() {
                    setState(() {
                      stuff++;
                      print(stuff);
                    });
                  }),
                  child: Stats(
                    name: 'TP: ',
                    stat: mech.type.toString(),
                  ),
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
                  stat: '${movementPenalty(int.parse(mech.mp.toString()))}',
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
                GestureDetector(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                            title: const Text('Pilot Skill'),
                            content: TextField(
                              maxLength: 1,
                              controller: textEditingController,
                              keyboardType: TextInputType.number,
                              onChanged: (text) {
                                text == '' ||
                                        int.parse(text) > 7 ||
                                        int.parse(text) == 0
                                    ? null
                                    : setState(() {
                                        ref
                                            .read(favoritesProvider.notifier)
                                            .setPilotSkill(mech.id.toString(),
                                                int.parse(text));
                                      });
                              },
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Set Skill',
                              ),
                            )));
                  },
                  child: Row(
                    children: [
                      Text(
                        'Skill: ',
                        style: TextStyle(
                          color: AppColors.lightGray,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      mech.skill == ''
                          ? Icon(
                              Icons.edit,
                              size: 20,
                              color: AppColors.accentOrange,
                            )
                          : Text(
                              mech.skill.toString(),
                              style: TextStyle(
                                color: AppColors.techCyan,
                                fontSize: 14,
                              ),
                            ),
                    ],
                  ),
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
      children: [
        Text(
          name,
          style: TextStyle(
            color: AppColors.lightGray,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          stat,
          style: TextStyle(
            color: AppColors.techCyan,
            fontSize: 14,
          ),
        )
      ],
    );
  }
}
