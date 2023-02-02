import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:alpha_strike/src/models/mech.dart';

class FavoriteMechsNotifier extends StateNotifier<List<Mech>> {
  FavoriteMechsNotifier() : super([]);

  void addMech(Mech mech) {
    state = [...state, mech];
  }

  void removeMech(Mech mech) {
    state.remove(mech);
    state = [...state];
  }



/*   // Let's mark a todo as completed
  void toggle(String todoId) {
    state = [
      for (final todo in state)
        // we're marking only the matching todo as completed
        if (todo.id == todoId)
          // Once more, since our state is immutable, we need to make a copy
          // of the todo. We're using our `copyWith` method implemented before
          // to help with that.
          todo.copyWith(completed: !todo.completed)
        else
          // other todos are not modified
          todo,
    ];
  } */
}

// Finally, we are using StateNotifierProvider to allow the UI to interact with
// our TodosNotifier class.
final favoriteMechsProvider =
    StateNotifierProvider<FavoriteMechsNotifier, List<Mech>>((ref) {
  return FavoriteMechsNotifier();
});
