import 'dart:ui';

import 'package:flutter/material.dart';

import '../crops/users.dart';
import '../data/user.dart';

class CropImageWidget extends StatefulWidget {
  final String imagePath;
  final String cropName;
  final int totalSellerNo;

  const CropImageWidget({
    required this.imagePath,
    required this.cropName,
    required this.totalSellerNo,
  });

  @override
  State<CropImageWidget> createState() => _CropImageWidgetState();
}

class _CropImageWidgetState extends State<CropImageWidget> {
  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    return InkWell(
      onTap: () {
        var filteredNumbers = userList.where((user) => user.crops.containsKey(widget.cropName)).toList();

        Navigator.push(context, MaterialPageRoute(builder: (context)=>Users(cropName: widget.cropName,availableList: filteredNumbers,),),);
      },
      child: Material(
        color: Theme.of(context).colorScheme.surfaceContainer,
        elevation: 4,
        borderRadius: const BorderRadius.all(
          Radius.circular(12),
        ),
        shadowColor: Colors.black54,
        clipBehavior: Clip.hardEdge,
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 140,
              width: double.infinity,
              child: Image.asset(
                widget.imagePath,
                fit: BoxFit.cover,
              ),
            ),
            Text(
              widget.cropName,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                // color: Colors.black,
              ),
            ),
            Text(
              'Total Sellers: ${widget.totalSellerNo}',
              style: const TextStyle(
                fontSize: 14,
                // color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
