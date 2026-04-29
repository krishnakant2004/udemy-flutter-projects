import 'dart:math';

import 'package:flutter/material.dart';
// import 'package:get/get_state_manager/src/simple/list_notifier.dart';
import '../crops/crops.dart';
import '../detectionPages/Tab_page.dart';
import '../widgets/drawer_screen.dart';
import 'image_tap_screen.dart';
import 'listViewContent/CropDetail.dart';
import 'listViewContent/about.dart';
import 'listViewContent/farming.dart';
import 'listViewContent/preservative.dart';
import 'listViewContent/tool.dart';
import 'package:navigation/data/cropename.dart';
import '../crops_widget/singlecropLayout.dart';

class SilverWidget extends StatefulWidget {
  const SilverWidget({super.key, required this.ontoggleTheme});
  final void Function(bool value) ontoggleTheme;
  @override
  State<SilverWidget> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<SilverWidget> {
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _scrollController.dispose();
    super.dispose();
  }

  bool _isSwitched = false;

  // void onselectDraweritem(String item) async {
  //   Navigator.pop(context);
  //   if (item == "Filter") {
  //     await Navigator.of(context).push(
  //       // MaterialPageRoute(
  //       //   builder: (context) => const FilterScreen(),
  //       // ),
  //     );
  //   }
  // }

  void ontapPredict() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext) => const TabPage(),
      ),
    );
  }

  // void onpressweather() {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (BuildContext) => LoadingScreen(
  //         fromPage: 'location',
  //       ),
  //     ),
  //   );
  // }

  final List<String> categories = [
    'About',
    'Buy',
    'Tools',
    'crop details',
    'presevatives',
    'farming'
  ];
  int _index = 1;

  final List<Widget> widgetLlist = [
    const About(),
    Crops(),
    const Tool(),
    const CropDetail(),
    const Preservative(),
    const Farming(),
  ];

  @override
  Widget build(BuildContext context) {
    Widget content = widgetLlist[_index];
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            // title:const Text("Farmer App"),
            expandedHeight: 150.0, // Height of the app bar when expanded
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Farmer app'),
              background: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ImageTapScreen(
                        imageStr: "assets/images/front.jpeg",
                      ),
                    ),
                  );
                },
                child: Image.asset(
                  "assets/images/front.jpeg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            actions: [
              Switch(
                  value: _isSwitched,
                  onChanged: (value) {
                    setState(() {
                      _isSwitched = value;
                    });
                    widget.ontoggleTheme(value);
                  }),
              IconButton(
                onPressed: ontapPredict,
                icon: const Icon(Icons.image_search_outlined),
              ),
            ],
          ),
          // SliverPersistentHeader for your pinned widget (horizontal ListView)
          SliverPersistentHeader(
            pinned: true, // This makes sure the widget is pinned when scrolled
            delegate: _SliverPersistentHeaderDelegate(
              minHeight: 60.0, // Minimum height of the header when pinned
              maxHeight: 60.0, // Maximum height of the header when expanded
              child: Container(
                color: const Color(0XffF0F8FF),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal, // Scroll horizontally
                    itemCount: categories.length, // Total number of items
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _index = index; // Update selected index
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            backgroundColor: index == _index
                                ? Theme.of(context)
                                    .colorScheme
                                    .onSurface // Highlighted button
                                : Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHigh, // Default button
                          ),
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              fontSize: 14,
                              color: index == _index
                                  ? Theme.of(context)
                                      .colorScheme
                                      .onPrimary // Text for selected
                                  : Theme.of(context)
                                      .colorScheme
                                      .onSurface, // Text for unselected
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          (_index == 1)
              ? SliverPadding(
            padding: const EdgeInsets.all(7.0),
            sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 180, // Maximum width for each item
                      crossAxisSpacing: 10.0,
                      mainAxisSpacing: 10.0,
                      childAspectRatio: 0.9,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      childCount: availabelCrops.length,
                      (context, index) {
                        var cropEntry = availabelCrops[index].entries.first;
                        return CropImageWidget(
                          cropName: cropEntry.key,
                          imagePath: cropEntry.value['imagePath'],
                          totalSellerNo: cropEntry.value['totalSellerNo'],
                        );
                      },
                    ),
                  ),
              )
              : SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: widgetLlist[_index],
                  ),
                ),
        ],
      ),
      // drawer: DrawerScreen(
      //   onselectdraweritem: onselectDraweritem,
      // ),
    );
  }
}

// 4. Custom SliverPersistentHeaderDelegate for controlling the pinned ListView
class _SliverPersistentHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _SliverPersistentHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => max(maxHeight, minHeight);

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverPersistentHeaderDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
