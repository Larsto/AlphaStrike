import 'package:alpha_strike/src/models/mech.dart';
import 'package:flutter/material.dart';
import 'package:riverpod/riverpod.dart';

class MechCard extends StatelessWidget {
  const MechCard({super.key, required this.mech});

  final Mech mech;

  @override
  Widget build(BuildContext context) {
    return Text('Mech name ${mech.title}');
  }
}
