import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:ecomercecourse/controller/auth/verifycodesignup_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';

import '../../../core/constant/color.dart';
import '../../widget/auth/customtextbodyauth.dart';
import '../../widget/auth/customtexttitleauth.dart';
import 'package:get/get.dart';
class VerifyCodeSihnUp extends StatelessWidget {
  const VerifyCodeSihnUp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(VerifyCodeSignUpControllerImp());
    VerifyCodeSignUpControllerImp controller = Get.put(VerifyCodeSignUpControllerImp());
    return Scaffold(
      appBar: AppBar(
        title: Text("Verification Code",style: Theme.of(context).textTheme.bodyLarge,),
        centerTitle: true,
        elevation: 2.0,
      ),
      body: GetBuilder<VerifyCodeSignUpControllerImp>(builder: (controller)=>
      controller.statusrequest == StatusRequest.loading ? Center(child: Text("Loading...."),):
      Padding(padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomTextTitleAuth(text: "44".tr,color:Color(0xff2132b2),),
              SizedBox(height: 10,),
              Container(alignment: Alignment.center,
                  child: CustomTextBodyAuth(text: "43".tr)),
              SizedBox(height: 20,),
              OtpTextField(
                numberOfFields: 6,
                borderColor: AppColor.blue,
                borderRadius: BorderRadius.circular(20),
                //focusedBorderColor: accentPurpleColor,
                // styles: otpTextStyles,
                showFieldAsBox: false,
                borderWidth: 4.0,
                //runs when a code is typed in
                onCodeChanged: (String code) {
                  //handle validation or checks here if necessary
                },
                //runs when every textfield is filled
                onSubmit: (String verificationCode) {
                  controller.goToSuccessSignUp();
                },
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
