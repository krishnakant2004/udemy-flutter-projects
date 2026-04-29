import 'package:flutter/material.dart';
import '../crops/crops.dart';
import '../detectionPages/Tab_page.dart';
import '../widgets/drawer_screen.dart';
import 'listViewContent/CropDetail.dart';
import 'listViewContent/about.dart';
import 'listViewContent/buy.dart';
import 'listViewContent/farming.dart';
import 'listViewContent/preservative.dart';
import 'listViewContent/tool.dart';

class CategoryItem extends StatefulWidget {
  const CategoryItem({super.key,required this.scaffoldKey,required this.ontoggleTheme});
  final void Function(bool value) ontoggleTheme;
  final GlobalKey<ScaffoldState> scaffoldKey;
  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {


  @override
  void initState() {
    super.initState();

  }
  bool _isSwitched=false;


  // void onselectDraweritem(String item) async {
  //   Navigator.pop(context);
  //   if (item == "Filter") {
  //     await Navigator.of(context).push(
  //       MaterialPageRoute(
  //         builder: (context) => const FilterScreen(),
  //       ),
  //     );
  //   }
  // }

  void ontapPredict(){
    Navigator.push(context, MaterialPageRoute(builder: (BuildContext)=>
        const TabPage(),
    ),);
  }

  // void onpressweather(){
  //     Navigator.push(context, MaterialPageRoute(builder: (BuildContext)=> LoadingScreen(
  //       fromPage: 'location',
  //     ),),);
  // }


  final List<String> categories = [
    'About','Buy', 'Tools', 'crop details', 'presevatives', 'farming'
  ];
  int _index=1;

  final List<Widget> widgetLlist=[
    const About(),
    Crops(),
    const Tool(),
    const CropDetail(),
    const Preservative(),
    const Farming(),
  ];


  @override
  Widget build(BuildContext context) {
    Widget content=widgetLlist[_index];
    return Scaffold(
     // floatingActionButton: ElevatedButton.icon(onPressed: onpressweather, label:
     // const Text("weather"),),
      appBar: AppBar(
        title: const Text("Farming dost"),
        actions: [
          Switch(value: _isSwitched, onChanged: (value){
            setState(() {
              _isSwitched=value;
            });
            widget.ontoggleTheme(value);
          }),
          IconButton(onPressed: ontapPredict, icon: const Icon(Icons.image_search_outlined),),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: double.infinity,
              decoration:const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(20),),),
              child: ClipRRect(
                borderRadius:const BorderRadius.all(Radius.circular(20),),
                  child: Image.asset("assets/images/front.jpeg",fit: BoxFit.cover ,)),
            ),
        const SizedBox(height: 10,),
        SizedBox(
          height: 50, // Adjust the height according to your needs
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ElevatedButton(
                  onPressed: () {
                   setState(() {
                     _index=index;
                   });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    backgroundColor: index == _index
                        ? Theme.of(context).colorScheme.onSurface // Different color for the "All" button
                        : Theme.of(context).colorScheme.surfaceContainerHigh, // Color for other buttons
                  ),
                  child: Text(
                    categories[index],
                    style: TextStyle(
                      fontSize: 14,
                      color: index == _index
                          ? Theme.of(context).colorScheme.onPrimary // Text color for the "All" button
                          : Theme.of(context).colorScheme.onSurface, // Text color for other buttons
                    ),
                  ),
                ),
              );
            },
          ),
        ),
            const SizedBox(height: 10,),
            Expanded(child: content),
          ],
        ),
      ),
      // drawer: DrawerScreen(
      //   onselectdraweritem: onselectDraweritem,
      // ),

    );
  }
}
