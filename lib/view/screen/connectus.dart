import 'package:ecomercecourse/controller/settings_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:url_launcher/url_launcher.dart';

class ConnectUs extends StatelessWidget {
  const ConnectUs({super.key});

  @override
  Widget build(BuildContext context) {
   SettingsController controller = Get.put(SettingsController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Connect Us",style: TextStyle(color: AppColor.white,fontWeight: FontWeight.bold),),
        centerTitle: true,backgroundColor: AppColor.blue,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              child: Text("Choose connecting method",style: TextStyle(color: AppColor.blue,fontWeight: FontWeight.bold,fontSize: 18),),),
              InkWell(
                onTap: (){
                launchUrl(Uri.parse("tel:+963996919671"));
                },
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 12),
                  child: Card(
                    color: AppColor.blue1,
                     child: ListTile(title: Text("By phone number"),trailing:Icon(Icons.phone_outlined) ,)
                      
                  ),
                ),
              ),
              InkWell(
                onTap: (){
                controller.goToConversation();
                },
                child: Container(
                  
                  child: Card(
                    color: AppColor.blue1,
                     child: ListTile(title: Text("By conversation"),trailing:Icon(Icons.help_outline) ,)
                      
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }
}