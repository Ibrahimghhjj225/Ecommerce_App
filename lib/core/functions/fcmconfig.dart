import 'package:ecomercecourse/controller/orders/pending_controller.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

requestPermissionNotification() async{
  NotificationSettings settings = await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true
  );
}
fcmconfig(){
  print("Hello------------------------------------");
  FirebaseMessaging.onMessage.listen((message){
    print("==================Notification================");
    print(message.notification!.title);
    print(message.notification!.body);
    FlutterRingtonePlayer().playAlarm();
    Get.snackbar(message.notification!.title!,message.notification!.body!);
    refreshPageNotification(message.data);
  });
}
refreshPageNotification(data){
  print("===========================page id");
print(data['pageid']);
  print("===========================page name");
print(data['pagename']);
  print("===========================Current Route");
print(Get.currentRoute);

if(Get.currentRoute == "orderdetails" && data['pagename'] == "order"){
  OredrsPendingController controller = Get.find();
  controller.refreshorder();
}
}