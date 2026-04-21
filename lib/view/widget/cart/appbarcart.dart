import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CusomAppbarCart extends StatelessWidget {
  final String titleCart;
  const CusomAppbarCart({super.key,required this.titleCart});

  @override
  Widget build(BuildContext context) {
    return Container(
           // alignment: Alignment.center,
            child: Row(
              children: [
                Expanded(child: Container(
                 // color: AppColor.blue,
                  alignment: Alignment.centerLeft,
                  child: IconButton(onPressed: (){
                    Get.back();
                  }, icon: Icon(Icons.arrow_back,color: AppColor.white,)))),
                 Expanded(child: Container(
                 // alignment: Alignment.center,
                  color: AppColor.blue,
                  child: Text(titleCart,style: TextStyle(fontSize: 25,height: 10,fontWeight: FontWeight.bold,color: AppColor.white),))),
              ],
            )
            );
  }
}