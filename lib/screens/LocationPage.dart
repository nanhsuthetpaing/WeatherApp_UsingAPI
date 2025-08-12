import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';

class LocationPage extends StatefulWidget {
  final String title;
  const LocationPage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() {
    return _LocationPageState();
  }
}

class _LocationPageState extends State<LocationPage> {
  double latitude = 0.0;
  double longitude = 0.0;


  Future<void> setLocationPermission()async{
    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied) {
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        if (Platform.isAndroid) {
          SystemNavigator.pop();
        } else if (Platform.isIOS) {
          exit(0);
        }
      }

    }
    getLocation();
  }


  Future<void> getLocation() async {
    try {
      await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 0,
        ),
      ).then(
        (value) {
          setState(() {
            latitude = value.latitude;
            longitude = value.longitude;
          });
        },
      );
    } catch (error) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Location service"),
      ),
      body: Column(
        children: [
          Text(latitude.toString()),
          SizedBox(
            height: 20,
          ),
          Text(longitude.toString()),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(
            onPressed: () {
              //getLocation();
              setLocationPermission();
            },
            child: Text("Location"),
          ),
        ],
      ),
    );
  }
}
