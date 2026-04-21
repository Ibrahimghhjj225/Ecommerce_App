import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:get/get.dart';

abstract class VerifyCodeController extends GetxController{
  checkCode();
  goToResetPassword();
}
class VerifyCodeControllerImp extends VerifyCodeController{
  late String verifycode;
  String? email;
  @override
  goToResetPassword() {
    Get.offNamed(AppRoute.resetpassword);
  }

  @override
  checkCode() {

  }
  @override
  void onInit() {
    // TODO: implement onInit
    email = Get.arguments['email'];
    super.onInit();
  }

}