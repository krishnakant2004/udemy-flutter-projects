import 'package:flutter/material.dart';
import 'package:navigation/widgets/drawer_screen.dart';
import '../provider/filter_provider.dart';
import 'category.dart';
import 'favorate_meal.dart';
import 'filter_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:navigation/provider/mealsProvider.dart';


class TabScreen extends ConsumerStatefulWidget {
  const TabScreen({super.key});

  @override
  ConsumerState<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends ConsumerState<TabScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  var _selectedindex = 0;

  void onselectedscreen(int index) {
    setState(() {
      _selectedindex = index;
    });
  }

  void onselectDraweritem(String item) async {
    Navigator.pop(context);
    if (item == "Filter") {
      await Navigator.of(context).push<Map<Filter,bool>>(
        MaterialPageRoute(
          builder: (context) => FilterScreen(),
        ),
      );
    }
  }



  @override
  Widget build(BuildContext context) {
    final availablemeals=ref.watch(availablemealFilter);
    String _tabtitle = "Categories";
    if (_selectedindex == 1) {
      _tabtitle = "Favorate";
    }
    Widget content = CategoryItem(
      scaffoldKey: _scaffoldKey,
      dummymeals:availablemeals,
    );
    if (_selectedindex == 1) {
      content = FavorateMeal(
        scaffoldKey: _scaffoldKey,
      );
    }
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text(_tabtitle),
      ),
      body: content,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedindex,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.set_meal), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favorate"),
        ],
        onTap: onselectedscreen,
      ),

      drawer: DrawerScreen(
        onselectdraweritem: onselectDraweritem,
      ),

    );
  }
}
