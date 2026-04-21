import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ecomercecourse/bindings/initialbindings.dart';
import 'package:ecomercecourse/core/localization/translation.dart';
import 'package:ecomercecourse/view/screen/language.dart';
import 'package:get/get.dart';
import 'package:ecomercecourse/routes.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/core/localization/changelocal.dart';
void main () async{
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  await Firebase.initializeApp();
  runApp(MyApp());
}
class MyApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    LocaleController controller = Get.put(LocaleController());
    return GetMaterialApp(
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: controller.appTheme,
      // locale: controller.language,
      //home:Test() ,
      home:Language() ,
      getPages: getPages,
      initialBinding: InitialBindigs(),
      // binding: MyBinding()
    );
  }
}
