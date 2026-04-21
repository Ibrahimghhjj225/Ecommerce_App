import 'package:flutter/material.dart';
import 'package:ecomercecourse/controller/auth/signup_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/validinput.dart';
import 'package:ecomercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:ecomercecourse/view/widget/auth/customtextbodyauth.dart';
import 'package:ecomercecourse/view/widget/auth/customtextfield.dart';
import 'package:ecomercecourse/view/widget/auth/customtextsignuporsignin.dart';
import 'package:ecomercecourse/view/widget/auth/customtexttitleauth.dart';
import 'package:get/get.dart';
class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
     Get.put(SignUpImp());
    return Scaffold(
        appBar: AppBar(
          elevation: 1.0,
          title: Text("Sign Up",style: Theme.of(context).textTheme.bodyLarge,),
          centerTitle: true,
        ),
        body: GetBuilder<SignUpImp>(builder: (controller)=>
        controller.statusrequest == StatusRequest.loading ? Center(child: Text("loading"),):
        Padding(padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formstate,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(child: CustomTextTitleAuth(text: "10".tr),) ,
                  CustomSizedBox(height: 10,),
                  Container(alignment: Alignment.center,
                      child: CustomTextBodyAuth(text: "24".tr)),
                  CustomSizedBox(height: 20,),
                  Customtextfield(
                    isobscure: false,
                      isNumber: false,
                      valid: (val){
                        return validInput(val!, 2, 30,"username");
                      },
                      myController: controller.username,
                      labeltext: "20".tr,
                      icon: Icon(Icons.person_outline),
                      hint: "23".tr),
                  CustomSizedBox(height: 20,),
                  Customtextfield(
                    isobscure: false,
                      isNumber: false,
                      valid: (val){
                        return validInput(val!, 2, 20, "email");
                      },
                      myController: controller.email,
                      labeltext: "18".tr,
                      icon: Icon(Icons.email_outlined),
                      hint: "12".tr),
                  CustomSizedBox(height: 20,),
                  Customtextfield(
                    isobscure: false,
                      isNumber: true,
                      valid: (val){
                        return validInput(val!, 2, 15, "phone");
                      },
                      myController: controller.phone,
                      labeltext: "21".tr,
                      icon: Icon(Icons.phone_outlined),
                      hint: "22".tr),
                  CustomSizedBox(height: 20,),
                  Customtextfield(
                     // isobscure: true,
                      isobscure:controller.isshowpassword,
                      isNumber: false,
                      valid: (val){
                        return validInput(val!, 2, 15, "password");
                      },
                      myController: controller.password,
                      labeltext: "19".tr,
                      icon: Icon(Icons.lock_outline),
                      hint: "13".tr),
                  CustomButtonAuth(text: "17".tr,onpressed: (){
                    controller.signUp();
                  },),
                  CustomTextSignUpOrSignIn(textInk:"15".tr , text: "25".tr,
                      onTap: (){
                        controller.goToSignin();
                      })


                ],
              ),
            ),
          ),
        ),)
    );
  }
}
class CustomSizedBox extends StatelessWidget {
  final double height;
  const CustomSizedBox({super.key,required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height,);
  }
}

