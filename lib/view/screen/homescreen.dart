import 'dart:io';

import 'package:ecomercecourse/controller/home/homescreen_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/view/widget/home/custombottomappbarhome.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomescreenControllerImp());
    return GetBuilder<HomescreenControllerImp>(builder: (controller)=>
    Scaffold(
      //backgroundColor: AppColor.blue,
      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.toNamed(AppRoute.cart);
      },
      elevation: 3,
      backgroundColor: AppColor.blue,
      child: Icon(Icons.shopping_basket_outlined , color: AppColor.white,),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar:CustomBottomAppBarHome(),
      body: WillPopScope(child: controller.listpage.elementAt(controller.currentpage),
       onWillPop: (){
        Get.defaultDialog(title: "Warning" ,
        titleStyle: TextStyle(color: AppColor.black,fontWeight: FontWeight.bold),
        backgroundColor: AppColor.blue1,
         middleText: "Do You Want Exit The App" ,
          //onConfirm: (){exit(0);},
         // onCancel: (){},
          confirm: InkWell(
            onTap: (){
              exit(0);
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.blue,
                borderRadius: BorderRadius.circular(20)
              ),
              child: Text("Confirm",style: TextStyle(color: AppColor.white),),
            ),
          ),
          cancel: InkWell(
            onTap: (){
              
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.blue,
                borderRadius: BorderRadius.circular(20)
              ),
              child: Text("Cancel",style: TextStyle(color: AppColor.white),),
            ),
          ),
          buttonColor: AppColor.blue,
          );
        return Future.value(false);
       })
    )
    );
  }
}