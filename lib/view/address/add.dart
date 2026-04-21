import 'package:ecomercecourse/controller/address/add_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddressAdd extends StatelessWidget {
  const AddressAdd({super.key});

  @override
  Widget build(BuildContext context) {
    AddAddressController controlleradd = Get.put(AddAddressController());
    return Scaffold(
      appBar: AppBar(
        title: Text("add new address",style: TextStyle(color: AppColor.white),),
        centerTitle: true,
        backgroundColor: AppColor.blue,
      ),
       body: Container(
        child: GetBuilder<AddAddressController>(builder: (controlleradd)=>
        controlleradd.statusRequest == StatusRequest.loading ? Center(child: Text("Loading..."),)
         : Column(
          children: [
          if(controlleradd.KGooglePlex != null)
          Expanded(child: Stack(
            alignment: Alignment.center,
            children: [
              GoogleMap(
                //mapType: MapType.hybrid,
                mapType: MapType.normal,
                markers: controlleradd.markers.toSet(),
                onTap: (latlong){
                controlleradd.addMarkers(latlong);
                },
                initialCameraPosition: controlleradd.KGooglePlex!,
              onMapCreated: (GoogleMapController controllermap){
              controlleradd.completercontroller.complete(controllermap);
              },
              ),
              Positioned(
                bottom: 10,              
                child: Container(child: CustomButtonAuth(text: "50".tr, onpressed: (){
                  controlleradd.goToAddressPartTow();
                }),),
              )
            ],
          ))
          ],
        )
        )
      ),
      
    );
  }
}