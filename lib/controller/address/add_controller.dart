import 'dart:async';

import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddAddressController extends GetxController{
  StatusRequest statusRequest = StatusRequest.loading;
  Position? position;
  List<Marker> markers = [];
  double? lat;
  double? long;
  Completer<GoogleMapController> completercontroller = Completer<GoogleMapController>();
   CameraPosition? KGooglePlex ;
   addMarkers(LatLng){
    markers.clear();
   markers.add(Marker(markerId: MarkerId("1") , position: LatLng));
   lat = LatLng.latitude;
   long = LatLng.longitude;
   update();
   }
    /*static const CameraPosition _klake = CameraPosition(
      bearing: 192.8334901395799,
      target:LatLng(37.43296265331129 , -122.08832357078792),
      tilt: 59.440717697143555,
      zoom: 19.151926040649414 );*/
      getCurrentLocation() async {
        var position = await Geolocator.getCurrentPosition();
        KGooglePlex = CameraPosition(
    target: LatLng(position.latitude, position.longitude),
    zoom: 14.4746,
    );
    statusRequest = StatusRequest.none;
    update();
      }
      goToAddressPartTow(){
        Get.toNamed(AppRoute.addressaddpart2 , arguments: {"lat":lat , "long":long});
      }

      @override
  void onInit() {
    //completercontroller = Completer<GoogleMapController>();
    getCurrentLocation();
    super.onInit();
  }


  /*
  double lat1 = 32.554627;
  double long1 = 36.884705;
  double lat2 = 36.446418;
  double long2 = 38.973501;
  getCurrentLocationApp() async {
    StreamSubscription<Position>? positionStream;
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if(serviceEnabled == false){
      print("الرجاء تشغيل الموقع على جهازك");
      return ;
    }else{
      print("Location Enabled");
    }
    permission = await Geolocator.checkPermission();
    print(permission);
    if(permission == LocationPermission.denied){
      permission = await Geolocator.requestPermission();
      if(permission == LocationPermission.denied){
        print("denied");
      }
    }
    if(permission == LocationPermission.whileInUse){
      print("whileInUse");
      //الموقع متحرك
      /*
      positionStream = Geolocator.getPositionStream().listen(Position? position){
        print(position == null ? "Unknown" : '${position!.latitude.toString()},${position.longitude.toString()}');
      }*/
      //الموقع ثابت
      Position position = await Geolocator.getCurrentPosition();
      print("==========================");
      print(position.latitude);
      print("=============================");
      print(position.longitude);

      //لحساب المسافة بين نقطتين
      double distanceInMeters = Geolocator.distanceBetween(lat1, long1, lat2 , long2);
      print("============================");
      print(distanceInMeters/1000);

    }

    
  }
  void initState(){
    getCurrentLocationApp();
   // super.initState();
  }
  void dispose(){
    
  }*/

}