import 'dart:async';

import 'package:ecomercecourse/data/models/orders_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrdersDetailsController extends GetxController{
  late OrdersModel ordersModel;
  List<Marker> markers = [];
  double? lat;
  double? long;
  Position? position;
  Completer<GoogleMapController> completercontroller = Completer<GoogleMapController>();
  CameraPosition? KGooglePlex ;
  initialData(){
     KGooglePlex = CameraPosition(
    target: LatLng(12.56, 23.767),
    zoom: 14.4746,
    );
  }
  @override
  void onInit() {
    ordersModel = Get.arguments['ordersmodel'];
    initialData();
    super.onInit();
  }
}