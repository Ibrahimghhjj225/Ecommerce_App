import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyService extends GetxService{
  late SharedPreferences sharedpreferences;
  Future<MyService> init() async {
   // await Firebase.initializeApp();
    sharedpreferences = await SharedPreferences.getInstance();
    
    return this;
  }
}
initialServices () async {
  await Get.putAsync(()=>MyService().init());
}
