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
    List<Mech> addMech = [...state.mechs];
    addMech.add(mech);

    state = state.copyWith(mechs: addMech, isLoading: false);
  }

  addDamage(Mech mech) async {
    print('Moro ${mech}');
    List<Mech> mechList = [...state.mechs];
    mechList[0].structure = '5';

    state = state.copyWith(mechs: mechList, isLoading: false);
  }

  removeMech(Mech mech) async {
    List<Mech> addMech = [...state.mechs];
    addMech.remove(mech);

    state = state.copyWith(mechs: addMech, isLoading: false);
  }
}
