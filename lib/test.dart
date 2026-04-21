import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ecomercecourse/controller/test_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:get/get.dart';
class TestView extends StatelessWidget {
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TestController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Title"),
      ),
      body: GetBuilder<TestController>(builder: (controller){
        if(controller.statusrequest == StatusRequest.loading){
          return const Center(child: Text("Loading"),);
        }else if(controller.statusrequest == StatusRequest.offlinefailure){
          return const Center(child: Text("Offline faluier"),);
        }else if(controller.statusrequest == StatusRequest.serverfailure){
          return const Center(child: Text("Server fauiler"),);
        }else {
          return ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (context , index){
                return Text("${controller.data}");
              });
        }
      }),
    );
  }
}