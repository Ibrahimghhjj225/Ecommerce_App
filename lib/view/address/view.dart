import 'package:ecomercecourse/controller/address/view_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart' show StatusRequest;
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/data/models/homemodel/address_model.dart';
import 'package:ecomercecourse/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressView extends StatelessWidget {
  const AddressView({super.key});

  @override
  Widget build(BuildContext context) {
   AddressViewController controller = Get.put(AddressViewController());
    return Scaffold(
      appBar: AppBar(
        title: Text("49".tr,style: TextStyle(color: AppColor.white),),
        backgroundColor: AppColor.blue,
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.toNamed(AppRoute.addressadd);
      },child: Icon(Icons.add),
      backgroundColor: AppColor.blue,
      ),
      body: GetBuilder<AddressViewController>(builder: (controller)=> controller.statusRequest == StatusRequest.loading ?
      Center(child: CircularProgressIndicator(),) :
      Container(
        child: ListView.builder(
          itemCount: controller.data.length,
          itemBuilder: (context , i){
          return Card(
            child: CardAddress(addressModel: controller.data[i] , onPressed: (){
              controller.deleteAddress(controller.data[i].addressId! as String);
            },) ,
          );
          },
        ),
      ) ,
      )
    );
  }
}
class CardAddress extends StatelessWidget {
  final AddressModel addressModel;
  final void Function()? onPressed;
  const CardAddress({super.key, required this.addressModel, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.green,
      child: Container(
        padding: EdgeInsets.all(10),
        child: ListTile(
         // title: Text(addressModel.addressName!),
         // subtitle: Text("${addressModel.addressCity!}-${addressModel.addressStreet!}",style: TextStyle(color: AppColor.white),),
          trailing: IconButton(onPressed: onPressed, icon: Icon(Icons.delete_outline , color: AppColor.white,)),
        ),
      ),
    );
  }
}