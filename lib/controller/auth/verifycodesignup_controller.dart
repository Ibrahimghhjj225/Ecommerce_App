import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/data/datasource/remote/auth/verifycodesignup.dart';
import 'package:get/get.dart';

abstract class VerifyCodeSignUpController extends GetxController{
  //late String verifycode;
  String? email;
  late String verifycode;
  VerifycodesignupData verifycodesignupData = VerifycodesignupData(Get.find());
  late StatusRequest statusrequest;
  checkemail();
  goToSuccessSignUp();
}
class VerifyCodeSignUpControllerImp extends VerifyCodeSignUpController{

  @override
  checkemail() {

  }

  @override
  goToSuccessSignUp() async {
    statusrequest = StatusRequest.loading;
    update();
    var response = await verifycodesignupData..postData(email!, verifycode);
    print("================================$response");
    statusrequest = handlingData(response);
    if(StatusRequest.success == statusrequest){
      // if(response['status'] == "success"){
      Get.offNamed(AppRoute.successsignup);
    }
    else{
      Get.defaultDialog(title: "Warning", middleText: "ooooo");
      statusrequest = StatusRequest.failure;
    }

    update();

  }
  @override
  void onInit() {
    // TODO: implement onInit
    email = Get.arguments['email'];
    super.onInit();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

}