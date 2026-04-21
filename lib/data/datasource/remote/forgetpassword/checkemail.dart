import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class CheckemailData {
  Crud crud;
  CheckemailData(this.crud);
  postdata(String email) async {
    var response = await crud.posttData(AppLink.checkemail, {
      email : "email"
    });
    return response.fold((l)=>l, (r)=>r);
  }
}