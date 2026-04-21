import 'package:flutter/cupertino.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/auth/signin.dart';
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

abstract class LoginController extends GetxController{
  login();
  goToSignup();
  goToForgetPassword();
}
class LoginControllerImp extends LoginController{
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  SigninData logindata = SigninData(Get.find());
  late TextEditingController password;
  late TextEditingController email;
  StatusRequest? statusrequest;
  MyService myservice = Get.find();
  bool isshowpassword = true;
  showPassword(){
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }
  @override
  login() async{
    if(formstate.currentState!.validate()){
      statusrequest = StatusRequest.loading;
      update();
      //var response = await logindata.postData(email.text, password.text) ;
      var response = await logindata.postData(email.text,password.text,);
      print("======================response is $response");
      if (response == null) {
        statusrequest = StatusRequest.serverfailure;
        update();
        return;
      }
      statusrequest = handlingData(response);
      if(StatusRequest.success == statusrequest){
        if(response['status'] == "success"){
          // data.add(response['data']);
          if(response['data']['users_approve'] == 1){
          myservice.sharedpreferences.setString("id" , response['data']['users_id'].toString(),);
          String userid = myservice.sharedpreferences.getString("id")!;
          myservice.sharedpreferences.setString("email", response['data']['users_email']);
         // myservice.sharedpreferences.setString("step", "2");
          print("EMAIL = ${email.text}");
          //print("PASSWORD = ${password.text}");
          FirebaseMessaging.instance.subscribeToTopic("users");
          FirebaseMessaging.instance.subscribeToTopic("users${userid}");

          Get.offNamed(AppRoute.homepage);
          }else{
            Get.toNamed(AppRoute.checkemail,arguments: {"email": email.text});
          }
        }else{
          Get.defaultDialog(title: "60".tr , middleText: "62".tr);
          statusrequest = StatusRequest.failure;
        }
      }
    }
    update();
  }
  @override
  goToSignup() {
    Get.offNamed(AppRoute.signup);
  }
  @override
  goToForgetPassword() {
    Get.toNamed(AppRoute.homepage);
  }
  @override
  void onInit() {
   /* FirebaseMessaging.instance.getToken().then((value) {
      print("Value is ============ $value");
      String? token = value;
    });*/
    email    = TextEditingController();
    password = TextEditingController();
    super.onInit();}
  @override
  void dispose() {
    super.dispose();
    password.dispose();
    email.dispose();
  }
}