import 'package:ecomercecourse/controller/notification_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:jiffy/jiffy.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
   NotificationController controller = Get.put(NotificationController());
    return Scaffold(
      body: GetBuilder<NotificationController>(builder: (controller)=>
      controller.statusrequest == StatusRequest.loading ? Center(child: Text("Loading..."),) : 
      Container(
        padding: EdgeInsets.all(10),
        child: ListView(
          children: [
            Center(child: Text("Notifications",style: TextStyle(fontSize: 18 , color: AppColor.blue,fontWeight: FontWeight.bold),),),
            SizedBox(height: 20,),
            ...List.generate(controller.data.length, (index)=> Container(
              margin: EdgeInsets.symmetric(vertical: 5),
              child: Stack(
                children: [
                  ListTile(
                    dense: true,
                    title: Text("${controller.data[index]['notifications_title']}"),
                    subtitle: Text("${controller.data[index]['notifications_body']}"),
                    //trailing: Text("${controller.data[index]['notifications_datetime']}"),
                  ),
                 // Positioned(child:  Text("${jiffy(controller.data[index]['notifications_datetime'] , "yyyy-MM-dd").fromat()}" , style: TextStyle(color: AppColor.blue,fontWeight: FontWeight.bold),),)
                ],
              ),
            ))
          ],
        ),)
      ),
    );
  }
}