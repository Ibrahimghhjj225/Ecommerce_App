import 'package:ecomercecourse/core/services/services.dart';
import 'package:flutter/cupertino.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/data/datasource/remote/auth/signup.dart';
import 'package:get/get.dart';

abstract class SignUp extends GetxController{
  signUp();
  goToSignin();
}



class SignUpImp extends SignUp{

  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  MyService myService = Get.find();
  SignupData signupData = SignupData(Get.find());
  List data = [];
  late TextEditingController username;
  late TextEditingController password;
  late TextEditingController email;
  late TextEditingController phone;
  StatusRequest? statusrequest;
  bool isshowpassword = true;
  showPassword(){
    isshowpassword = isshowpassword == true ? false : true;
    update();
  }
  @override signUp() async {
    var formdata = formstate.currentState;
    if(formdata!.validate()){
      statusrequest = StatusRequest.loading;
      update();
      var response = await signupData.postData(username.text, email.text, phone.text, password.text);
      print("================================$response");
      if (response == null) {
        statusrequest = StatusRequest.serverfailure;
        update();
        return;
      }

      statusrequest = handlingData(response);
      if(StatusRequest.success == statusrequest){
        if(response['status'] == "success"){
          //??
          myService.sharedpreferences.setString("id",response['data']['users_id'].toString());
          print("++++++++++++++++++++++++++++++++++++++++++");
          print(myService.sharedpreferences.getString("id"));
         // myService.sharedpreferences.setString("phone", response['data']['users_phone'].toString(),);
          //myService.sharedpreferences.setString("email", response['data']['users_email'].toString(),);
          //myService.sharedpreferences.setString("username", response['data']['users_name'].toString(),);
          Get.offNamed(AppRoute.homepage
              , arguments: {"email" : email.text}
          );
        } else{
          Get.defaultDialog(title: "60".tr , middleText: "61".tr);
          statusrequest = StatusRequest.failure;
        }
      }
      update();
      print("valid");
    }else{
      print("not valid");
    }

  }
  @override
  goToSignin() {
    Get.toNamed(AppRoute.login);
  }
  @override
  void onInit() {
    username = TextEditingController();
    email    = TextEditingController();
    phone    = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
    username.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    
  }
}

/*
abstract class SignUpController extends GetxController {
  signUp();
  goToSignIn();
}

class SignUpControllerImp extends SignUpController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;

   StatusRequest statusRequest = StatusRequest.none;

  SignupData signupData = SignupData(Get.find());

  List data = [];

  @override
  signUp() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading; 
      update() ; 
      var response = await signupData.postData(
          username.text, password.text, email.text, phone.text);
      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status'] == "success") {
          // data.addAll(response['data']);
          Get.offNamed(AppRoute.homepage  ,arguments: {
            "email" : email.text
          });
        } else {
          Get.defaultDialog(title: "ُWarning" , middleText: "Phone Number Or Email Already Exists") ; 
          statusRequest = StatusRequest.failure;
        }
      }
      update();
    } else {
      
    }
  }

  @override
  goToSignIn() {
    Get.offNamed(AppRoute.login);
  }

  @override
  void onInit() {
    username = TextEditingController();
    phone = TextEditingController();
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    username.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }
}*/

