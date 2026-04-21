import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class ResetpasswordData {
  Crud crud;
  ResetpasswordData(this.crud);
  postdata(String email , String password) async{
    var response = await crud.posttData(AppLink .resetpassword, {
      email : "email",
      password : "password"
    });
    return response.fold((l)=>l, (r)=>r);
  }
}