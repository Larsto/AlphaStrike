import 'dart:convert';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/services.dart' as rootBundle;

class MechService {
  FirebaseRemoteConfig firebaseRemoteConfig = FirebaseRemoteConfig.instance;

  Future<List<dynamic>> fetchMechs() async {
    await Future.delayed(const Duration(seconds: 0));
    final mechsData = await rootBundle.rootBundle.loadString('data/mechs.json');
    //final mechsDataa = await rootBundle.rootBundle.loadString(firebaseRemoteConfig.getString('mech_data'));
    // print(mechsDataa);
    return json.decode(mechsData) as List<dynamic>;
  }
}
