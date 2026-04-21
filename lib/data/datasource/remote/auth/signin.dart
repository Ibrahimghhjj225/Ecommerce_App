import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class SigninData{
  Crud crud;
  SigninData(this.crud);
  postData(String email, String password) async {
    var response = await crud.posttData(AppLink.signin, {
      "email" : email,
      "password" : password

    });
    return response.fold((l) => l, (r) => r);
  }
}