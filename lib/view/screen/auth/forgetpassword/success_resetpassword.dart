import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/auth/successresetpassword_controller.dart';
import '../../../../core/constant/color.dart';
import '../../../widget/auth/custombuttonauth.dart';

class SuccessResetpassword extends StatelessWidget {
  const SuccessResetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessResetPasswordControllerImp controller = Get.put(SuccessResetPasswordControllerImp());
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
