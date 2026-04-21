import 'package:flutter/material.dart';
import 'package:ecomercecourse/controller/onboarding_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:get/get.dart';
class CustomButtonOnBoarding extends GetView<OnBoardingControllerImp> {
  //final String? text;
  const CustomButtonOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 30),
      height: 40,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
      child: MaterialButton(onPressed: (){
        controller.next();
      },
        padding: EdgeInsets.symmetric(horizontal: 100,vertical: 4),
        color: AppColor.blue,
        child: Text("68".tr,style: TextStyle(color: AppColor.white),),

      ),);
  }
}

