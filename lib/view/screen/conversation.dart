import 'package:ecomercecourse/controller/settings_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class Conversation extends StatelessWidget {
  const Conversation({super.key});

  @override
  Widget build(BuildContext context) {
   SettingsController controller = Get.put(SettingsController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Conversation"),
        centerTitle: true,
        backgroundColor: AppColor.blue,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: controller.title ,
              decoration: InputDecoration(
                hint: Text("Title"),
              ),
            ),
            SizedBox(height: 10,),
            TextFormField(
              controller: controller.message ,
              decoration: InputDecoration(
                hint: Text("message"),
              ),
            ),
            MaterialButton(onPressed: (){
              
            },
            color: AppColor.blue,
            child: Text("Send",style: TextStyle(color: AppColor.white),),
            )
          ],
        ),
      ),
    );
  }
}