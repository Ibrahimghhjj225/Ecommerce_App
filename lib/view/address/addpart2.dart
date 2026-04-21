import 'package:ecomercecourse/controller/address/addpart2_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/functions/validinput.dart';
import 'package:ecomercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:ecomercecourse/view/widget/auth/customtextfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/utils.dart';

class AddAddressPart2 extends StatelessWidget {
  const AddAddressPart2({super.key});

  @override
  Widget build(BuildContext context) {
    Addpart2Controller controller = Get.put(Addpart2Controller());
    return Scaffold(
    appBar: AppBar(
      title: Text("51".tr,style: TextStyle(color: AppColor.white,fontWeight: FontWeight.bold),),
      backgroundColor: AppColor.blue,
    ),
    body: Container(
      padding: EdgeInsets.all(10),
      child: GetBuilder<Addpart2Controller>(builder: (controller)=>
      controller.statusRequest == StatusRequest.loading ? Center(child: CircularProgressIndicator(),) 
      : ListView(
        children: [
        Customtextfield(
          isobscure: false,
          labeltext: "54".tr,
          icon: Icon(Icons.location_city_outlined),
          hint: "52".tr,
          myController: controller.city!,
          valid: (val){
            validInput(val!, 3, 100, "username");
            },
          isNumber: false),
          SizedBox(height: 10,),
          Customtextfield(
            isobscure: false,
            labeltext: "55".tr, 
            icon: Icon(Icons.streetview_outlined), 
            hint: "53".tr, 
            myController: controller.street!, 
            valid: (val){}, 
            isNumber: false),
            SizedBox(height: 10,),
            Customtextfield(
              isobscure: false,
            labeltext: "56".tr, 
            icon: Icon(Icons.title_outlined), 
            hint: "57".tr, 
            myController: controller.name!, 
            valid: (val){}, 
            isNumber: false),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100),
              child: CustomButtonAuth(
                text: "58".tr, 
                onpressed: (){
                controller.addAddress();
              }),
            )
        ],
      )
      ),
    ),

    );
  }
}