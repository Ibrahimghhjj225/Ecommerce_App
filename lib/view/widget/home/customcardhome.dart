import 'package:ecomercecourse/controller/home/homepage_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class CustomCardHome extends GetView<HomeControllerImp> {
  final String title;
  final String body;
  const CustomCardHome({super.key,required this.title,required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
                margin: EdgeInsets.only(
                  //horizontal: 15,
                  bottom: 8,
                  top: 8
                 ),
                child: Stack(children: [
                  Container(height: 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: AppColor.blue,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: ListTile(
                      title: Text(title , style: TextStyle(color: AppColor.white , fontSize: 20),),
                      subtitle: Text("Cashback 20%" , style: TextStyle(color: AppColor.white , fontSize: 20),),
                    ),
                  ),
                  Positioned(
                      top: -30,
                      //right:controller.lang == "en" ? -30 : null,
                     // left: controller.lang == "ar" ? -30 : null,
                     right: -30,
                      child:Container(
                        height: 140,
                        width: 140,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(160),
                            color: AppColor.blue1
                        ),
                      ) )
                ],),
              );
  }
}
