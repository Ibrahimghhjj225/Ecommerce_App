import 'package:ecomercecourse/core/class/statusrequest.dart';

handlingData (response){
  if(response is StatusRequest){
    return response;
   // print("ffffffffff");
  }else{
    return StatusRequest.success;
  }
}