import 'package:flutter/material.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/validinput.dart';
import 'package:ecomercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:ecomercecourse/view/widget/auth/customtextfield.dart';
import 'package:ecomercecourse/view/widget/auth/customtexttitleauth.dart';
import 'package:get/get.dart';

import '../../../../controller/auth/resetpassword_controller.dart';
import '../../../widget/auth/customtextbodyauth.dart';
class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ResetPasswordControllerImp());
    return Scaffold(
        appBar: AppBar(
          title: Text("40".tr,style: Theme.of(context).textTheme.bodyLarge,),
          centerTitle: true,
          elevation: 2.0,
        ),
        body: GetBuilder<ResetPasswordControllerImp>(builder: (controller)=>
        controller.statusrequest == StatusRequest.loading ? Center(child: Text("Loading..."),):
        Padding(padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formstate,
              child: Column(
                children: [
                  CustomTextTitleAuth(text: "35".tr,color:Color(0xff2132b2),),
                  SizedBox(height: 10,),
                  Container(alignment: Alignment.center,
                      child: CustomTextBodyAuth(text: "34".tr)),
                  SizedBox(height: 20,),
                  Customtextfield(
                      isobscure: true,
                      isNumber: false,
                      valid: (val){
                        return validInput(val!, 8, 10, "password");
                      },
                      labeltext: "19".tr,
                      icon: Icon(Icons.email_outlined), hint: "13".tr,
                      myController:controller. password ),
                  SizedBox(height: 20,),
                  Customtextfield(
                      isobscure: true,
                      isNumber: false,
                      valid: (val){
                        return validInput(val!, 5, 10, "password");
                      },
                      labeltext: "41".tr, icon: Icon(Icons.lock_outline),
                      hint: "42".tr, myController:controller.repassword ),
                  CustomButtonAuth(text: "33".tr,onpressed: (){
                    controller.goToSuccessResetPassword();
                  },)
                ],
              ),
            ),
          ),
        ),
        )
    );
  }
}
