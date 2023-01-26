import 'package:alpha_strike/src/services/mech_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:alpha_strike/src/models/mech.dart';

part 'mech_provider.freezed.dart';

@freezed
abstract class MechState with _$MechState {
  const factory MechState({
    @Default([]) List<Mech> mechs,
    @Default(true) bool isLoading,
  }) = _MechState;

  const MechState._();
}

final mechsProvider =
    StateNotifierProvider<MechNotifier, MechState>((ref) => MechNotifier());

class MechNotifier extends StateNotifier<MechState> {
  MechNotifier() : super(const MechState()) {
    loadMechs();
  }

  loadMechs() async {
    final mechsList = await MechService().fetchMechs();
    final mechs = mechsList.map((e) => Mech.fromJson(e)).toList();
    state = state.copyWith(mechs: mechs, isLoading: false);
  }

  addMech(mech) async {
    List<Mech> addedMechs = [];
    mech.add(Mech(
        unit: "",
        type: "",
        pointValue: "",
        size: "",
        mechVariant: "",
        tmm: "",
        movement: "",
        jump: "",
        role: "",
        skill: "",
        damageShort: "",
        damageMedium: "",
        damageLong: "",
        overheatValue: "",
        armor: "",
        structure: "",
        specialAbilities: "",
        image: ""));

        state = state.copyWith(mechs: addedMechs, isLoading: false);
  }

  filterMechs(filter) async {
    final mechList = await MechService().fetchMechs();
    final mechs = mechList
        .map((e) => Mech.fromJson(e))
        .toList()
        .where((element) =>
            element.unit!.toLowerCase().contains(filter.toLowerCase()))
        .toList();

    state = state.copyWith(mechs: mechs, isLoading: false);
  }
}
