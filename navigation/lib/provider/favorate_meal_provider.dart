import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:navigation/models/meals.dart';

class FavorateMealNotifier extends StateNotifier<List<Meal>>{
  FavorateMealNotifier():super([]);

  bool ontogglefavoratemealicon(Meal meal){
    final isitempresent = state.contains(meal);
    if (isitempresent) {
      state=state.where((m)=>m.id!=meal.id).toList();
      return true;
    } else {
      state=[...state,meal];
      return false;
    }

  }


}

final favorateMealProvider=StateNotifierProvider<FavorateMealNotifier,List<Meal>>((ref){
  return FavorateMealNotifier();
});

