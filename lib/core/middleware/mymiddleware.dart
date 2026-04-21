import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
class MyMiddleware extends GetMiddleware{
  @override
  int? get priority => 1;
  MyService myservice = Get.find();
  @override
  RouteSettings? redirect(String? route){
    if(myservice.sharedpreferences.getString("step") == "2"){
      return RouteSettings(name: AppRoute.homepage);
    }
    if(myservice.sharedpreferences.getString("step") == "1"){
      return RouteSettings(name: AppRoute.login);
    }
    return null;
  }
}