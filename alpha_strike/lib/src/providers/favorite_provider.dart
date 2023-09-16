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
    final mechsList = json.decode(mechsData.toString()) as List<dynamic>;
    final mechs = mechsList.map((e) => Mech.fromJson(e)).toList();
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
    addMech.add(Mech(
        id: uuid.v1(),
        unit: mech.unit,
        type: mech.type,
        pointValue: mech.pointValue,
        basePoints: mech.basePoints,
        size: mech.size,
        mechVariant: mech.mechVariant,
        tmm: mech.tmm,
        movement: mech.movement,
        jump: mech.jump,
        role: mech.role,
        skill: mech.skill,
        damageShort: mech.damageShort,
        damageMedium: mech.damageMedium,
        damageLong: mech.damageLong,
        overheatValue: mech.overheatValue,
        heat: mech.heat,
        armor: mech.armor,
        armorDamage: mech.armorDamage,
        structure: mech.structure,
        structureDamage: mech.structureDamage,
        engine: mech.engine,
        fireControl: mech.fireControl,
        mp: mech.mp,
        weapons: mech.weapons,
        specialAbilities: mech.specialAbilities,
        image: mech.image));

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
        Mech(
            id: selectedMech.id,
            unit: selectedMech.unit,
            type: selectedMech.type,
            pointValue: mechPoints.toString(),
            basePoints: selectedMech.basePoints,
            size: selectedMech.size,
            mechVariant: selectedMech.mechVariant,
            tmm: selectedMech.tmm,
            movement: selectedMech.movement,
            jump: selectedMech.jump,
            role: selectedMech.role,
            skill: skill.toString(),
            damageShort: selectedMech.damageShort,
            damageMedium: selectedMech.damageMedium,
            damageLong: selectedMech.damageLong,
            overheatValue: selectedMech.overheatValue,
            heat: selectedMech.heat,
            armor: selectedMech.armor,
            armorDamage: selectedMech.armorDamage,
            structure: selectedMech.structure,
            structureDamage: selectedMech.structureDamage,
            engine: selectedMech.engine,
            fireControl: selectedMech.fireControl,
            mp: selectedMech.mp,
            weapons: selectedMech.weapons,
            specialAbilities: selectedMech.specialAbilities,
            image: selectedMech.image);

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, points: points, isLoading: true);
  }

  changeHeat(String id, int heat) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        Mech(
            id: selectedMech.id,
            unit: selectedMech.unit,
            type: selectedMech.type,
            pointValue: selectedMech.pointValue,
            basePoints: selectedMech.basePoints,
            size: selectedMech.size,
            mechVariant: selectedMech.mechVariant,
            tmm: selectedMech.tmm,
            movement: selectedMech.movement,
            jump: selectedMech.jump,
            role: selectedMech.role,
            skill: selectedMech.skill,
            damageShort: selectedMech.damageShort,
            damageMedium: selectedMech.damageMedium,
            damageLong: selectedMech.damageLong,
            overheatValue: selectedMech.overheatValue,
            heat: heat.toString(),
            armor: selectedMech.armor,
            armorDamage: selectedMech.armorDamage,
            structure: selectedMech.structure,
            structureDamage: selectedMech.structureDamage,
            engine: selectedMech.engine,
            fireControl: selectedMech.fireControl,
            mp: selectedMech.mp,
            weapons: selectedMech.weapons,
            specialAbilities: selectedMech.specialAbilities,
            image: selectedMech.image);

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: true);
  }

  changeArmorDamage(String id, int damage) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        Mech(
            id: selectedMech.id,
            unit: selectedMech.unit,
            type: selectedMech.type,
            pointValue: selectedMech.pointValue,
            basePoints: selectedMech.basePoints,
            size: selectedMech.size,
            mechVariant: selectedMech.mechVariant,
            tmm: selectedMech.tmm,
            movement: selectedMech.movement,
            jump: selectedMech.jump,
            role: selectedMech.role,
            skill: selectedMech.skill,
            damageShort: selectedMech.damageShort,
            damageMedium: selectedMech.damageMedium,
            damageLong: selectedMech.damageLong,
            overheatValue: selectedMech.overheatValue,
            heat: selectedMech.heat,
            armor: selectedMech.armor,
            armorDamage: damage.toString(),
            structure: selectedMech.structure,
            structureDamage: selectedMech.structureDamage,
            engine: selectedMech.engine,
            fireControl: selectedMech.fireControl,
            mp: selectedMech.mp,
            weapons: selectedMech.weapons,
            specialAbilities: selectedMech.specialAbilities,
            image: selectedMech.image);

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: true);
  }

  changeStructureDamage(String id, int damage) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        Mech(
            id: selectedMech.id,
            unit: selectedMech.unit,
            type: selectedMech.type,
            pointValue: selectedMech.pointValue,
            basePoints: selectedMech.basePoints,
            size: selectedMech.size,
            mechVariant: selectedMech.mechVariant,
            tmm: selectedMech.tmm,
            movement: selectedMech.movement,
            jump: selectedMech.jump,
            role: selectedMech.role,
            skill: selectedMech.skill,
            damageShort: selectedMech.damageShort,
            damageMedium: selectedMech.damageMedium,
            damageLong: selectedMech.damageLong,
            overheatValue: selectedMech.overheatValue,
            heat: selectedMech.heat,
            armor: selectedMech.armor,
            armorDamage: selectedMech.armorDamage,
            structure: selectedMech.structure,
            structureDamage: damage.toString(),
            engine: selectedMech.engine,
            fireControl: selectedMech.fireControl,
            mp: selectedMech.mp,
            weapons: selectedMech.weapons,
            specialAbilities: selectedMech.specialAbilities,
            image: selectedMech.image);

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  changeCriticalEngine(String id, int hit) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        Mech(
            id: selectedMech.id,
            unit: selectedMech.unit,
            type: selectedMech.type,
            pointValue: selectedMech.pointValue,
            basePoints: selectedMech.basePoints,
            size: selectedMech.size,
            mechVariant: selectedMech.mechVariant,
            tmm: selectedMech.tmm,
            movement: selectedMech.movement,
            jump: selectedMech.jump,
            role: selectedMech.role,
            skill: selectedMech.skill,
            damageShort: selectedMech.damageShort,
            damageMedium: selectedMech.damageMedium,
            damageLong: selectedMech.damageLong,
            overheatValue: selectedMech.overheatValue,
            heat: selectedMech.heat,
            armor: selectedMech.armor,
            armorDamage: selectedMech.armorDamage,
            structure: selectedMech.structure,
            structureDamage: selectedMech.structureDamage,
            engine: hit.toString(),
            fireControl: selectedMech.fireControl,
            mp: selectedMech.mp,
            weapons: selectedMech.weapons,
            specialAbilities: selectedMech.specialAbilities,
            image: selectedMech.image);

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  changeCriticalFireControl(String id, int hit) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        Mech(
            id: selectedMech.id,
            unit: selectedMech.unit,
            type: selectedMech.type,
            pointValue: selectedMech.pointValue,
            basePoints: selectedMech.basePoints,
            size: selectedMech.size,
            mechVariant: selectedMech.mechVariant,
            tmm: selectedMech.tmm,
            movement: selectedMech.movement,
            jump: selectedMech.jump,
            role: selectedMech.role,
            skill: selectedMech.skill,
            damageShort: selectedMech.damageShort,
            damageMedium: selectedMech.damageMedium,
            damageLong: selectedMech.damageLong,
            overheatValue: selectedMech.overheatValue,
            heat: selectedMech.heat,
            armor: selectedMech.armor,
            armorDamage: selectedMech.armorDamage,
            structure: selectedMech.structure,
            structureDamage: selectedMech.structureDamage,
            engine: selectedMech.engine,
            fireControl: hit.toString(),
            mp: selectedMech.mp,
            weapons: selectedMech.weapons,
            specialAbilities: selectedMech.specialAbilities,
            image: selectedMech.image);

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  changeCriticalMp(String id, int hit) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        Mech(
            id: selectedMech.id,
            unit: selectedMech.unit,
            type: selectedMech.type,
            pointValue: selectedMech.pointValue,
            basePoints: selectedMech.basePoints,
            size: selectedMech.size,
            mechVariant: selectedMech.mechVariant,
            tmm: selectedMech.tmm,
            movement: selectedMech.movement,
            jump: selectedMech.jump,
            role: selectedMech.role,
            skill: selectedMech.skill,
            damageShort: selectedMech.damageShort,
            damageMedium: selectedMech.damageMedium,
            damageLong: selectedMech.damageLong,
            overheatValue: selectedMech.overheatValue,
            heat: selectedMech.heat,
            armor: selectedMech.armor,
            armorDamage: selectedMech.armorDamage,
            structure: selectedMech.structure,
            structureDamage: selectedMech.structureDamage,
            engine: selectedMech.engine,
            fireControl: selectedMech.fireControl,
            mp: hit.toString(),
            weapons: selectedMech.weapons,
            specialAbilities: selectedMech.specialAbilities,
            image: selectedMech.image);

    _saveList(mechList, state.points);

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  changeCriticalWeapons(String id, int hit) async {
    final selectedMech =
        state.mechs.where((element) => element.id == id).single;
    final mechList = [...state.mechs];

    mechList[mechList.indexWhere((element) => element.id == selectedMech.id)] =
        Mech(
            id: selectedMech.id,
            unit: selectedMech.unit,
            type: selectedMech.type,
            pointValue: selectedMech.pointValue,
            basePoints: selectedMech.basePoints,
            size: selectedMech.size,
            mechVariant: selectedMech.mechVariant,
            tmm: selectedMech.tmm,
            movement: selectedMech.movement,
            jump: selectedMech.jump,
            role: selectedMech.role,
            skill: selectedMech.skill,
            damageShort: selectedMech.damageShort,
            damageMedium: selectedMech.damageMedium,
            damageLong: selectedMech.damageLong,
            overheatValue: selectedMech.overheatValue,
            heat: selectedMech.heat,
            armor: selectedMech.armor,
            armorDamage: selectedMech.armorDamage,
            structure: selectedMech.structure,
            structureDamage: selectedMech.structureDamage,
            engine: selectedMech.engine,
            fireControl: selectedMech.fireControl,
            mp: selectedMech.mp,
            weapons: hit.toString(),
            specialAbilities: selectedMech.specialAbilities,
            image: selectedMech.image);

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
