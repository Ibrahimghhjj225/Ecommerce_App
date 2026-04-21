import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class VerifycodeForgetpasswordData {
  Crud crud;
  VerifycodeForgetpasswordData(this.crud);
  postdata(String $email , String $verifycode) async {
    var response = await crud.posttData(AppLink.verifycodeforgetpassword, {
      // email : "email",
      // password : "password"
    });
    return response.fold((l)=>l, (r)=>r);
  }
}