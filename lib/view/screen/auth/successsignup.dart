import 'package:flutter/material.dart';
import 'package:ecomercecourse/controller/auth/successsignup_controller.dart';
import 'package:ecomercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:get/get.dart';

import '../../../core/constant/color.dart';

class SuccessSignUp extends StatelessWidget {
  const SuccessSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessSignUpControllerImp controller = Get.put(SuccessSignUpControllerImp());
    return Scaffold(
      appBar:   AppBar(
        backgroundColor: AppColor.backgroundcolor,
        elevation: 0.0,
        centerTitle: true,
        title: Text("32".tr,style: Theme.of(context).textTheme.bodyLarge,),),
      body: Padding(padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Center(child: Icon(Icons.check_circle_outline,size: 200,color: AppColor.blue,)),
            Text("37".tr,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30,color: AppColor.blue),),
            Spacer(),
            Container(
              width: double.infinity,
              child: CustomButtonAuth(text:"31".tr , onpressed: (){
                controller.goToLogin();
              }),),
            SizedBox(height: 50,)
          ],
        ),
      ),
    );
  }
}
