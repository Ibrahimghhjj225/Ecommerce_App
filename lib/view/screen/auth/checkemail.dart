import 'package:flutter/material.dart';
import 'package:ecomercecourse/controller/auth/checkemail_controller.dart';
import 'package:ecomercecourse/core/functions/validinput.dart';
import 'package:ecomercecourse/view/widget/auth/custombuttonauth.dart';
import 'package:ecomercecourse/view/widget/auth/customtextfield.dart';
import 'package:ecomercecourse/view/widget/auth/customtexttitleauth.dart';
import 'package:get/get.dart';
import '../../widget/auth/customtextbodyauth.dart';
class CheckEmail extends StatelessWidget {
  const CheckEmail({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CheckEmailControllerImp());
    return Scaffold(
        appBar: AppBar(
          title: Text("27".tr,style: Theme.of(context).textTheme.bodyLarge,),
          centerTitle: true,
          elevation: 2.0,
        ),
        body: GetBuilder<CheckEmailControllerImp>(builder: (controller)=>
            Padding(padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    CustomTextTitleAuth(text: "38".tr,color:Color(0xff2132b2),),
                    SizedBox(height: 10,),
                    Container(alignment: Alignment.center,
                        child: CustomTextBodyAuth(text: "26".tr)),
                    SizedBox(height: 20,),
                    Customtextfield(
                      isobscure: false,
                        isNumber: false,
                        valid: (val){
                          return validInput(val!, 5, 100, "email");
                        },
                        labeltext: "18".tr,
                        icon: Icon(Icons.email_outlined),
                        hint: "12".tr,
                        myController:controller.email ),
                    CustomButtonAuth(text: "30".tr,
                      onpressed: (){controller.goToVerifyCode();},)
                  ],
                ),
              ),
            ),
        )
    );
  }
}
