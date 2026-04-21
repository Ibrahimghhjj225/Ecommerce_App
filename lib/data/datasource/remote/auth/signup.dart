import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';
class SignupData {
  Crud crud ;
  SignupData(this.crud);
  postData(String username,String email,String phone , String password,) async {
    var response = await crud.posttData(AppLink.signup, {
      "username" : username,
      "phone" : phone,
      "email" : email,
      "password" : password,
      
    });
    // null => return
    return  response.fold((l) => l, (r) => r);
  }
}