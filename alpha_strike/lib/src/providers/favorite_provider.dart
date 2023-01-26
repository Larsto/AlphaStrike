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
    StateNotifierProvider<MechNotifier, FavoriteState>((ref) => MechNotifier());

class MechNotifier extends StateNotifier<FavoriteState> {
  MechNotifier() : super(const FavoriteState()) {}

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
}
