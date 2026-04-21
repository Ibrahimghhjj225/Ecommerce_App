import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class VerifycodesignupData {
  Crud crud ;
  VerifycodesignupData(this.crud);
  postData(String email , String verifycode) async {
    var response = await crud.posttData(AppLink.verifycode, {
      "email" : email,
      "verifycode" : verifycode
    });
    return response.fold((l) => l, (r) => r);
  }
}