import 'package:alpha_strike/src/models/mech.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MechCard extends StatelessWidget {
  const MechCard({super.key, required this.mech});

  final Mech mech;

  @override
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/card'),
      child: Container(
        padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: const EdgeInsets.all(10),
            height: 120,
            color: const Color(0xfff7f7f7),
            child: Row(
              children: <Widget>[
                Container(
                  width: 80,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.network(mech.image.toString()),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: <Widget>[
                        Text("${mech.unit} (${mech.pointValue})",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 10),
                        Text(mech.mechVariant.toString(),
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                            maxLines: 3)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
