import 'package:alpha_strike/src/services/mech_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:alpha_strike/src/models/mech.dart';

part 'favorite_provider.freezed.dart';

@freezed
abstract class FavoriteMechState with _$FavoriteMechState {
  const factory FavoriteMechState({
    @Default([]) List<Mech> mechs,
    @Default(true) bool isLoading,
  }) = _FavoriteMechState;

  const FavoriteMechState._();
}

final favoriteMechsProvider =
    StateNotifierProvider<FavoriteMechNotifier, FavoriteMechState>(
        (ref) => FavoriteMechNotifier());

class FavoriteMechNotifier extends StateNotifier<FavoriteMechState> {
  FavoriteMechNotifier() : super(const FavoriteMechState());

  addMech(index) async {
    final mechList = await MechService().fetchMechs();
    final mech = mechList[index].toList();


    state = state.copyWith(mechs: mech, isLoading: false);
  }
}
