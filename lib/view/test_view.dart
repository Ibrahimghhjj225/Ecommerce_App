import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:ecomercecourse/controller/test_controller.dart';
import 'package:ecomercecourse/core/class/handlingdataview.dart';
import 'package:get/get.dart';
/*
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
        return HandlingDataView(statusrequest: controller.statusrequest,widget: ListView.builder(
            itemCount: controller.data.length,
            itemBuilder: (context , index){
              return Text("${controller.data}");
            }),);

      }

      ),
    );
  }
}*/