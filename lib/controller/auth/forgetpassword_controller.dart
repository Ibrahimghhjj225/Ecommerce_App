import 'package:flutter/cupertino.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/data/datasource/remote/forgetpassword/checkemail.dart';
import 'package:get/get.dart';

abstract class ForgetPasswordController extends GetxController{

  checkemail();
// goToResetPassword();
}


class ForgetPasswordControllerImp extends ForgetPasswordController{
  CheckemailData checkemaildata = CheckemailData(Get.find());

  late TextEditingController password;
  late TextEditingController email;
  StatusRequest? statusrequest ;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  @override
  checkemail() async{
    if(formstate.currentState!.validate()){
      statusrequest = StatusRequest.loading;
      update();
      var response = await checkemaildata.postdata(email.text) ;
      print("======================response is $response");
      statusrequest = handlingData(response);
      if(StatusRequest.success == statusrequest){
        if(response['status'] == "success"){
          // data.add(response['data']);
          Get.offNamed(AppRoute.homepage);
        }else{
          Get.defaultDialog(title: "Warning" , middleText: "Email or password not correct");
          statusrequest = StatusRequest.failure;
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

  }

  /* @override
  goToResetPassword() {
    Get.toNamed(AppRoute.resetpassword);
  }*/
  @override
  void onInit() {
    super.onInit();
    checkemail();
    password = TextEditingController();
    email    = TextEditingController();
  }
  @override
  void dispose() {
    super.dispose();
    password.dispose();
    email.dispose();
  }
}