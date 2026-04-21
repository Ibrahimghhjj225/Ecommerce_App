import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController{
  MyService myService = Get.find();
  late TextEditingController title;
  late TextEditingController message;
  logout(){
    String userid = myService.sharedpreferences.getString("id")!;
    FirebaseMessaging.instance.unsubscribeFromTopic("users");
    FirebaseMessaging.instance.unsubscribeFromTopic("users${userid}");
    myService.sharedpreferences.clear();
    Get.offAllNamed(AppRoute.login);
  }
  goToConnectUs(){
  Get.toNamed(AppRoute.connectus);
  }
  goToConversation(){
    Get.toNamed(AppRoute.conversation);
  }
  @override
  void onInit() {
    title = TextEditingController();
    message = TextEditingController();
    super.onInit();
  }
  @override
  void dispose() {
    title.dispose();
    message.dispose();
    super.dispose();
  }

}