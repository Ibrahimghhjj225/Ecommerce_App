import 'package:ecomercecourse/core/services/services.dart';
import 'package:get/get.dart';

translateDatabase(columnar , columnen){
  MyService myService = Get.find();
  if(myService.sharedpreferences.getString("lang") == "ar"){
    return columnar;
  }else{
    return columnen;
  }
}