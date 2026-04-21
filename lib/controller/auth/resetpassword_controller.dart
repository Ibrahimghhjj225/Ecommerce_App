import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/data/datasource/remote/forgetpassword/resetpassword.dart';
import 'package:get/get.dart';

abstract class ResetPasswordController extends GetxController{
  resetPassword();
  goToSuccessResetPassword();
}
class ResetPasswordControllerImp extends ResetPasswordController{
  late TextEditingController password;
  late TextEditingController repassword;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  StatusRequest? statusrequest;
  ResetpasswordData resetpasswordData = ResetpasswordData(Get.find());
  @override
  resetPassword() {

  }
  @override
  goToSuccessResetPassword() async {
    if(password.text != repassword.text)
      return Get.defaultDialog(title: "warning", middleText: "repassword is not same password");

    /* if(formstate.currentState!.validate()){
      statusrequest = StatusRequest.loading;
      update();
      var response = await resetpasswordData.postdata(email, password.text);
statusrequest = handlingData(response);
if(StatusRequest.success == statusrequest){
  if(response['status'] == "success"){
Get.offNamed(AppRoute.successresetpassword);
  }else {
    Get.defaultDialog(title: "warning" , middleText: "try again");
    statusrequest = StatusRequest.failure;
  }
}
    }*/

  }

  @override
  void onInit() {
    super.onInit();
    password = TextEditingController();
    repassword = TextEditingController();
  }
  @override
  void dispose() {
    super.dispose();
    password.dispose();
    repassword.dispose();
  }
}