import 'package:farmerdost/screens/vedio.dart';
import 'package:flutter/material.dart';
import 'package:farmerdost/screens/profile.dart';
import 'package:farmerdost/screens/profile/views/Favotate.dart';
import 'package:farmerdost/screens/silver_widget.dart';
import 'package:farmerdost/widgets/drawer_screen.dart';
import '../detectionPages/Tab_page.dart';
import 'cart.dart';
import 'category.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class TabScreen extends ConsumerStatefulWidget {
  const TabScreen({super.key,required this.ontoggleTheme});
  final void Function(bool value) ontoggleTheme;
  @override
  ConsumerState<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends ConsumerState<TabScreen> {
 // final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  var _selectedindex = 0;

  void onselectedscreen(int index) {
    if(_selectedindex!=index){
      setState(() {
        _selectedindex = index;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
   final  List<Widget> Screens=[
     SilverWidget(                                    //CategoryItem
      ontoggleTheme: widget.ontoggleTheme,
    ),
     const FavotateScreen(
    ),
     const Vedio(),
     const TabPage(),
    const Cart(),
    const ProfileScreen(),
    ];

    return Scaffold(
     // key: _scaffoldKey,
      body: Screens[_selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        elevation: 12,
        type: BottomNavigationBarType.fixed, // Ensures all items are shown
        currentIndex: _selectedindex,
        onTap: onselectedscreen,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.youtube_searched_for),
            label: 'vedios',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image_search_outlined),
            label: 'Detect',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'My Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
