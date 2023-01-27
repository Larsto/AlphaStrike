import 'package:alpha_strike/src/services/mech_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:alpha_strike/src/models/mech.dart';

part 'favorite_provider.freezed.dart';

@freezed
abstract class FavoriteState with _$FavoriteState {
  const factory FavoriteState({
    @Default([]) List<Mech> mechs,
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

  loadFavorites() async {
    state = state.copyWith(mechs: [], isLoading: false);
  }

  addMech(Mech mech) async {
    List<Mech> addMech = [];
    addMech.add(Mech(
        unit: mech.unit,
        type: mech.type,
        pointValue: mech.pointValue,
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
        armor: mech.armor,
        structure: mech.structure,
        specialAbilities: mech.specialAbilities,
        image: mech.image));

    state = state.copyWith(mechs: addMech, isLoading: false);
  }
}
