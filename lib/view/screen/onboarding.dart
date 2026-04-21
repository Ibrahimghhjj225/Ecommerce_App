import 'package:flutter/material.dart';
import 'package:ecomercecourse/controller/onboarding_controller.dart';
import 'package:ecomercecourse/view/widget/onboarding/custombutton.dart';
import 'package:ecomercecourse/view/widget/onboarding/customslider.dart';
import 'package:ecomercecourse/view/widget/onboarding/dotcontroller.dart';
import 'package:get/get.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnBoardingControllerImp());
    return Scaffold(
        body: SafeArea(
            child: Column(
              children: [
                Expanded(
                    flex: 3,
                    child:Customslider()
                ),

                Expanded(
                  flex: 1,
                  child: Column(
                    children: const[
                      Dotcontroller(),
                      Spacer(flex: 2,),
                      CustomButtonOnBoarding()
                    ],
                  ),
                )

              ],
            ))
    );
  }
}
