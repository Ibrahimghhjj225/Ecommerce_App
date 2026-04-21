import 'package:flutter/material.dart';
import 'package:ecomercecourse/controller/auth/forgetpassword_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/validinput.dart';
import 'package:ecomercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:ecomercecourse/view/widget/auth/customtextfield.dart';
import 'package:ecomercecourse/view/widget/auth/customtexttitleauth.dart';
import 'package:get/get.dart';

import '../../../widget/auth/customtextbodyauth.dart';
class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ForgetPasswordControllerImp());
    return Scaffold(
        appBar: AppBar(
          title: Text("14".tr,style: Theme.of(context).textTheme.bodyLarge,),
          centerTitle: true,
          elevation: 2.0,
        ),
        body: GetBuilder<ForgetPasswordControllerImp>(builder: (controller)=>
        controller.statusrequest == StatusRequest.loading ? Center(child: Text("Loading..."),):
        Padding(padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formstate,
              child: Column(
                children: [
                  CustomTextTitleAuth(text: "27".tr,color:Color(0xff2132b2),),
                  SizedBox(height: 10,),
                  Container(alignment: Alignment.center,
                      child: CustomTextBodyAuth(text: "29".tr)),
                  SizedBox(height: 20,),
                  Customtextfield(
                    isobscure: false,
                      isNumber: false,
                      valid: (val){
                        return validInput(val!, 5, 15, "email");
                      },
                      labeltext: "18".tr,
                      icon: Icon(Icons.email_outlined),
                      hint: "12".tr,
                      myController:controller.email ),
                  CustomButtonAuth(text: "30",
                    onpressed: (){controller.checkemail();},)
                ],
              ),
            ),
          ),
        ),
        )
    );
  }
}
