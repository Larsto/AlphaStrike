import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:alpha_strike/src/models/mech.dart';
import 'package:uuid/uuid.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

part 'favorite_provider.freezed.dart';

@freezed
abstract class FavoriteState with _$FavoriteState {
  const factory FavoriteState({
    @Default([]) List<Mech> mechs,
    @Default(0) int points,
    @Default(true) bool isLoading,
  }) = _FavoriteState;

  const FavoriteState._();
}

final favoritesProvider =
    StateNotifierProvider<FavoriteNotifier, FavoriteState>(
        (ref) => FavoriteNotifier());

class FavoriteNotifier extends StateNotifier<FavoriteState> {
  FavoriteNotifier() : super(const FavoriteState()) {
    loadFavorites();
  }

  final uuid = const Uuid();

  void _saveList(List<Mech> mechs, int points) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    List<String> mechsEncoded =
        mechs.map((mechs) => jsonEncode(mechs.toJson())).toList();
    await sharedPreferences.setStringList('mechs', mechsEncoded);
    await sharedPreferences.setInt('points', points);
  }

  loadFavorites() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    final mechsData = sharedPreferences.getStringList('mechs') ?? [];
    final mechs = mechsData
        .map((mechJson) => Mech.fromJson(json.decode(mechJson)))
        .toList();
    final points = sharedPreferences.getInt('points') ?? 0;

    state = state.copyWith(mechs: mechs, points: points, isLoading: false);
  }

  addPoints(int points) {
    switch (points) {
      case 1:
        return 33;
      case 2:
        return 22;
      case 3:
        return 11;
      case 4:
        return 0;
      case 5:
        return -5;
      case 6:
        return -10;
      case 7:
        return -15;
      default:
        return 0;
    }
  }

  addMech(Mech mech) async {
    List<Mech> addMech = [...state.mechs];
    addMech.add(mech.copyWith(id: uuid.v1()));

    int points = state.points + int.parse(mech.pointValue.toString());

    _saveList(addMech, points);

    state = state.copyWith(mechs: addMech, points: points, isLoading: false);
  }

  setPilotSkill(String id, int skill) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    int mechPoints =
        addPoints(skill) + int.parse(selectedMech.basePoints.toString());
    int substractOld =
        state.points - int.parse(selectedMech.pointValue.toString());
    int points = mechPoints + substractOld;

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        selectedMech.copyWith(
      pointValue: mechPoints.toString(),
      skill: skill.toString(),
    );

    _saveList(mechList, points);

    state = state.copyWith(mechs: mechList, points: points, isLoading: true);
  }

  changeHeat(String id, int heat) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        selectedMech.copyWith(heat: heat.toString());

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: true);
  }

  changeArmorDamage(String id, int damage) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        selectedMech.copyWith(armorDamage: damage.toString());

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: true);
  }

  changeStructureDamage(String id, int damage) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        selectedMech.copyWith(structureDamage: damage.toString());

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  changeCriticalEngine(String id, int hit) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        selectedMech.copyWith(engine: hit.toString());

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  changeCriticalFireControl(String id, int hit) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        selectedMech.copyWith(fireControl: hit.toString());

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  changeCriticalMp(String id, int hit) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        selectedMech.copyWith(mp: hit.toString());

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  changeCriticalWeapons(String id, int hit) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        selectedMech.copyWith(weapons: hit.toString());

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  removeMech(Mech mech) async {
    List<Mech> addMech = [...state.mechs];
    addMech.remove(mech);
    int points = state.points - int.parse(mech.pointValue.toString());

    _saveList(addMech, points);

    state = state.copyWith(mechs: addMech, points: points, isLoading: false);
  }
}
