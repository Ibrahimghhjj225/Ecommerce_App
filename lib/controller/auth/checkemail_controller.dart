import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/forgetpassword/checkemail.dart';
import 'package:ecomercecourse/view/screen/auth/checkemail.dart';
import 'package:flutter/cupertino.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:get/get.dart';
import 'package:ecomercecourse/core/functions/validinput.dart';

abstract class CheckEmailController extends GetxController{
  checkEmail();
  goToVerifyCode();
}
class CheckEmailControllerImp extends CheckEmailController{
  late TextEditingController email;
  MyService myService = Get.find();
  late StatusRequest statusRequest;
  CheckemailData checkemailData = CheckemailData(Get.find());
  @override
  checkEmail() {
   
  }/*
  @override
  CheckEmail() async{
    if(formstate.currentState!.validate()){
      statusRequest = StatusRequest.loading;
      update();
      //var response = await logindata.postData(email.text, password.text) ;
      var response = await checkemailData.postdata(email.text.trim(),);
      print("======================response is $response");
      if (response == null) {
        statusRequest = StatusRequest.serverfailure;
        update();
        return;
      }
      statusRequest = handlingData(response);
      if(StatusRequest.success == statusRequest){
        if(response['status'] == "success"){
          // data.add(response['data']);
          if(response['data']['users_approve'] == "1"){
          myService.sharedpreferences.setString("id" , response['data']['users_id'].toString(),);
          myService.sharedpreferences.setString("email", response['data']['users_email']);
          
         // myservice.sharedpreferences.setString("step", "2");
          print("EMAIL = ${email.text}");
          Get.offNamed(AppRoute.homepage);
          }else{
            Get.toNamed(AppRoute.checkemail,arguments: {"email": email.text});
          }
        }else{
          Get.defaultDialog(title: "60".tr , middleText: "62".tr);
          statusRequest = StatusRequest.failure;
        }
      }
    }
    update();
    /*
var formdata = formstate.currentState;
if(formdata!.validate()){
  print("valid");
}else{
  print("not valid");
}*/

  }*/

  @override
  goToVerifyCode() {
    Get.offNamed(AppRoute.verifycodesignup);
  }
  @override
  void onInit() {
    super.onInit();
    email = TextEditingController();
  }
  @override
  void dispose() {
    super.dispose();
    email.dispose();
  }

}