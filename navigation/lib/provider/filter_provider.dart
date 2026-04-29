import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:navigation/provider/mealsProvider.dart';
enum Filter {
  glutenFree,
  lactoseFree,
  vegetarian,
  vegan,
}

class filterNotifier extends StateNotifier<Map<Filter,bool>>{
  filterNotifier():super({
    Filter.glutenFree:false,
    Filter.lactoseFree:false,
    Filter.vegetarian:false,
    Filter.vegan:false,
  });
  void setFilter(Filter filter,bool isActive){
    state={
      ...state,
      filter:isActive,
    };
  }

  void setFilters(Map<Filter,bool> updatemap){
    state=updatemap;
  }
}

final filterprovider=StateNotifierProvider<filterNotifier,Map<Filter,bool>>((ref){
  return filterNotifier();
});

final availablemealFilter=Provider((ref){
  final mealdata=ref.watch(mealsProvider);
  final _selectedFilters=ref.watch(filterprovider);
  return mealdata.where((meal){
    if(!meal.isGlutenFree && _selectedFilters[Filter.glutenFree]!){
      return false;
    }if(!meal.isLactoseFree && _selectedFilters[Filter.lactoseFree]!){
      return false;
    }if(!meal.isVegan && _selectedFilters[Filter.vegan]!){
      return false;
    }if(!meal.isVegetarian && _selectedFilters[Filter.vegetarian]!){
      return false;
    }
    return true;
  }
  ).toList();
});