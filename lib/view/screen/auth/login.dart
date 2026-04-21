import 'package:flutter/material.dart';
import 'package:ecomercecourse/controller/auth/signin_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/functions/validinput.dart';
import 'package:ecomercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:ecomercecourse/view/widget/auth/customtextbodyauth.dart';
import 'package:ecomercecourse/view/widget/auth/customtextfield.dart';
import 'package:ecomercecourse/view/widget/auth/customtextsignuporsignin.dart';
import 'package:ecomercecourse/view/widget/auth/customtexttitleauth.dart';
import 'package:get/get.dart';
class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
     Get.put(LoginControllerImp());
    return Scaffold(
        appBar:AppBar(
          backgroundColor: AppColor.backgroundcolor,
          elevation: 0.0,
          centerTitle: true,
          title: Text("26".tr,style: Theme.of(context).textTheme.bodyLarge,),),
        body:GetBuilder<LoginControllerImp>(builder: (controller)=>
        //loading
        controller.statusrequest == StatusRequest.loading ? Center(child: Text("Loading..."),):
        Container(

          // alignment: Alignment.topCenter,
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
              key: controller.formstate,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // LogoAuth(),
                  Container(

                      child: CustomTextTitleAuth(text: "10".tr)),
                  SizedBox(height: 10,),
                  Container(alignment: Alignment.center,
                      child: CustomTextBodyAuth(text: "24".tr)),
                  SizedBox(height: 65,),
                  Customtextfield(
                    isobscure: true,
                    isNumber: false,
                    valid: (val){
                      return validInput(val!, 5, 100, "email");
                    },
                    myController: controller.email,
                    labeltext: "18".tr,icon: Icon(Icons.email_outlined),
                    hint: "12".tr,),
                  CustomSizedBox(),
                  GetBuilder<LoginControllerImp>(builder: (context)=>
                      Customtextfield(
                        isNumber: false,
                        isobscure:controller.isshowpassword,
                        onTapIcon: (){
                          controller.showPassword();
                        },
                        valid: (val){
                          return validInput(val!, 3, 30, "password");
                        },
                        myController: controller.password,
                        labeltext: "19".tr,icon: Icon(Icons.lock_outline),
                        hint: "13".tr,),
                  ),
                  SizedBox(height: 10,),
                  InkWell(
                      onTap: (){
                        controller.goToForgetPassword();
                      },
                      child: Text("14".tr,style: TextStyle(color: AppColor.blue),textAlign: TextAlign.end,)),

                  CustomButtonAuth(text: "15".tr,onpressed: (){
                    controller.login();
                  },),

                  CustomTextSignUpOrSignIn(textInk: "17".tr, text:"16".tr,
                    onTap: () {
                      controller.goToSignup();
                    }, )


                ],
              ),
            ),
          ),
        )
          ,)
    ) ;

  }
}class CustomSizedBox extends StatelessWidget {
  const CustomSizedBox({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 20,);
  }
}
