import 'package:ecomercecourse/controller/onboarding_controller.dart';

import 'package:flutter/material.dart';
import 'package:ecomercecourse/data/datasource/static/static.dart';
import 'package:get/get.dart';

import '../../../core/constant/color.dart';
class Customslider extends GetView<OnBoardingControllerImp> {
  const Customslider({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
        controller: controller.pageController,
        onPageChanged: (val){
          controller.onPageChanged(val);
        },
        itemCount: onBoardingList.length,itemBuilder: (context , i)=>Column(
      children: [
        Text(onBoardingList[i]!.title!,
            style:TextStyle(color: AppColor.black,fontWeight: FontWeight.bold,fontSize: 26) ),

        SizedBox(height: 50,),
        Container(width: double.infinity
            ,child: Image.asset(onBoardingList[i]!.image!,width: 200,height: 220,fit: BoxFit.cover,

            )),
        SizedBox(height: 50,),
        Container(alignment: Alignment.center,
            child: Text(onBoardingList[i]!.body!,textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22,color: AppColor.black,fontWeight: FontWeight.bold,))
        )
      ],
    ));
  }
}
