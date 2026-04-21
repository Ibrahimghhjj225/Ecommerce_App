import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/address_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

class Addpart2Controller extends GetxController{
  StatusRequest statusRequest = StatusRequest.none ;
  AddressData addressData = AddressData(Get.find());
  MyService myService = Get.find();
  List data = [];
  TextEditingController? name ;
  TextEditingController? city ;
  TextEditingController? street ;
  String? lat;
  String? long;
  addAddress() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addressData.AddAddress(
      myService.sharedpreferences.getString("id")!, 
      name!.text, 
      city!.text , 
      street!.text , 
      lat!, 
      long!);
      print("======================Controller $response");
      statusRequest = handlingData(response);
      if(StatusRequest.success == statusRequest){
        if(response['status'] == "success"){
          Get.offAllNamed(AppRoute.homepage);
        }
      }
  }
  intialData(){
    name = TextEditingController();
    city = TextEditingController();
    street = TextEditingController();
  lat = Get.arguments['lat'];
  long = Get.arguments['long'];
  print(lat);
  print(long);
  }
  @override
  void onInit() {
    intialData();
    super.onInit();
  }
}