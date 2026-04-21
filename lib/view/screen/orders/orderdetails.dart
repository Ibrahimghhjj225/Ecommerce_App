import 'package:ecomercecourse/controller/orders/orderdetails_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/utils.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Orderdetails extends StatelessWidget {
  const Orderdetails({super.key});

  @override
  Widget build(BuildContext context) {
   OrdersDetailsController controller = Get.put(OrdersDetailsController());
    return Scaffold(
      appBar: AppBar(
        title: Text("63".tr),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: ListView(children: [
         Card(
           child: Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 15),
             child: Column(
               children: [
                 Table(children: [
                  TableRow(children: [
                    Text("64".tr , textAlign: TextAlign.center,style: TextStyle(color: AppColor.blue,fontWeight: FontWeight.bold),),
                    Text("65".tr , textAlign: TextAlign.center,style: TextStyle(color: AppColor.blue,fontWeight: FontWeight.bold),),
                    Text("66".tr , textAlign: TextAlign.center,style: TextStyle(color: AppColor.blue,fontWeight: FontWeight.bold),),
                  ]),
                  TableRow(children: [
                    Text("Mac" , textAlign: TextAlign.center),
                    Text("23" , textAlign: TextAlign.center),
                    Text("1200\$" , textAlign: TextAlign.center),
                  ]),
                 ],),
                 SizedBox(height: 10,),
                 Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text("66".tr,textAlign: TextAlign.center,style: TextStyle(color:AppColor.blue,fontWeight: FontWeight.bold),),
           ),
               ],
             ),
           ),
         ),
         
         Card(child: Container(child: ListTile(
          title: Text("shipping address",style: TextStyle(color:AppColor.blue,fontWeight: FontWeight.bold),),
          subtitle: Text("data"),
         ),),),
         Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          height: 300,
          width: double.infinity,
          child:
          Text("data")
          /* GoogleMap(
                //mapType: MapType.hybrid,
                mapType: MapType.normal,
                markers: controller.markers.toSet(),
                
                initialCameraPosition: controller.KGooglePlex!,
              onMapCreated: (GoogleMapController controllermap){
              controller.completercontroller!.complete(controllermap);
              },
              ),*/ 
         )
        ],),
      ),
    );
  }
}