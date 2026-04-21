import 'package:ecomercecourse/controller/onboarding_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/material.dart';

import 'package:ecomercecourse/data/datasource/static/static.dart';
import 'package:get/get.dart';
class Dotcontroller extends StatelessWidget {
  const Dotcontroller({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingControllerImp>(builder: (controller)=>
        Row(mainAxisAlignment: MainAxisAlignment.center,children: [
          ...List.generate(onBoardingList.length, (index)=>
              AnimatedContainer(duration: Duration(microseconds: 2,),
                margin: EdgeInsets.only(right: 5),
                width: controller.currentpage == index ?20 : 5,
                height: 6,
                decoration: BoxDecoration(
                    color: AppColor.blue,
                    borderRadius: BorderRadius.circular(10)
                ),
              )
          )
        ],
        ));
  }
}
