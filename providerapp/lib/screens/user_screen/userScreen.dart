import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:gif/gif.dart';
import 'package:my_blind_app/utils/extensions.dart';
// import 'package:providerapp/utils/extensions.dart';

import 'components/app_bar.dart';

class Userscreen extends StatefulWidget {
  const Userscreen({super.key});

  @override
  State<Userscreen> createState() => _UserscreenState();
}

class _UserscreenState extends State<Userscreen> with SingleTickerProviderStateMixin{

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.gifProvider.setController(this);
  }
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          height: size.height,
          width: size.width,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/images/backgroungImage.png"),
                fit: BoxFit.cover),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const ProfileAvatar(),
                const Gap(40),
                Gif(
                  width: 170,
                  height: 170,
                  fit: BoxFit.cover,
                  fps: 50,
                  controller: context.gifProvider.gifController,
                //  autostart: Autostart.once,
                  placeholder: (context) =>
                  const Center(child: CircularProgressIndicator()),
                  image: const AssetImage("assets/sphere1.gif"),
                ),


              ],
            ),
          ),
        ),
        floatingActionButton:Row(
          children: [
            const Gap(20),
            ElevatedButton(onPressed: context.gifProvider.repeatAnimation, child:const Icon(Icons.add)),
            const Gap(20),
            ElevatedButton(onPressed: context.gifProvider.stopAnimation, child:const Icon(Icons.remove))
          ],
        ),
      ),
    );
  }
}
