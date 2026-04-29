import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import 'location_screen.dart';

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  void getLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();
    print("hello");

    if (permission == LocationPermission.denied) {
      // Handle case when permission is denied
      print('Location permission denied');
    } else if (permission == LocationPermission.deniedForever) {
      // Handle case when permission is permanently denied
      print('Location permission permanently denied');
    } else {
      // Permission granted, proceed with accessing location
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low);
      print(' Latitude: ${position.latitude}, Longitude: ${position.longitude}');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            //Get the current location
            Navigator.push(context, MaterialPageRoute(builder: (contex)=>LocationScreen()));
            getLocation();
          },
          child: Text('Get Location'),
        ),
      ),
    );
  }
}
