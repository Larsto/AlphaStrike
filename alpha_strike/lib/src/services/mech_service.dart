import 'dart:convert';
import 'package:flutter/services.dart' as rootBundle;

class MechService {
  Future<List<dynamic>> fetchMechs() async {
    await Future.delayed(Duration(seconds: 1));
    final mechsData = await rootBundle.rootBundle.loadString('data/mechs.json');
    return json.decode(mechsData) as List<dynamic>;
  }
}