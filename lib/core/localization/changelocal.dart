import 'package:ecomercecourse/core/constant/apptheme.dart';
import 'package:ecomercecourse/core/functions/fcmconfig.dart';
//import 'package:intl/locale.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
class LocaleController extends GetxController{


  Locale? language ;
  MyService myservices = Get.find();
  ThemeData appTheme = themeEnglish;


  changelanguage(String langcode){
    Locale locale = Locale(langcode);
    myservices.sharedpreferences.setString("lang",langcode);
    appTheme = langcode == "Ar" ? themeArabic : themeEnglish;
    Get.changeTheme(appTheme);
    Get.updateLocale(locale);
  }

  requestPermissionLocation() async{
    bool serviceEnabled;
    LocationPermission permission;
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if(!serviceEnabled){
      Get.snackbar("تنبيه", "الرجاء تشغيل الموقع الخاص بجهازك");
    }
    permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.denied){
      permission = await Geolocator.requestPermission();
      if(permission == LocationPermission.denied){
        Get.snackbar("تنبيه", "الرجاء اعطاء التطبيق صلاحية الوصول للموقع");
      }
    }
    if(permission == LocationPermission.deniedForever){
      Get.snackbar("تنبيه", "لا يمكن استخدام التطبيق من دون اللوكيشن");
    }
  }
  @override
  void onInit() {
    requestPermissionNotification();
    fcmconfig();
    requestPermissionLocation();
    String? sharedpreflang = myservices.sharedpreferences.getString("lang");
    changelanguage("Ar");
    if(sharedpreflang == "Ar"){
      language = Locale("Ar");
      appTheme = themeArabic;
    }else if(sharedpreflang == "En"){
      language = Locale("En");
      appTheme = themeEnglish;
    }else{
      language = Locale(Get.deviceLocale!.languageCode);
      appTheme = themeEnglish;
    }
    super.onInit();
  }

}