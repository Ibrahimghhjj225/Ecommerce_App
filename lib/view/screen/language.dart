import 'package:flutter/material.dart';
import 'package:ecomercecourse/core/constant/image_assets.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/localization/changelocal.dart';
//import 'package:ecomercecourse/view/widget/onbarding/language/custombuttonlang.dart';
import 'package:ecomercecourse/view/widget/onboarding/language/custombuttonlang.dart';
import 'package:get/get.dart';

class Language extends GetView<LocaleController> {
  const Language({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("1".tr,
                style: Theme.of(context).textTheme.bodyLarge),
            Custombuttonlang(textbutton: "العربية", image: Image.asset(AppImageAsset.saudiflag,fit: BoxFit.cover,),
              onPressed: (){
                controller.changelanguage("Ar");
                Get.toNamed(AppRoute.onboarding);
              },),
            Custombuttonlang(textbutton: "English", image: Image.asset(AppImageAsset.ukflag,fit: BoxFit.fill,),
              onPressed: (){
                controller.changelanguage("En");
                Get.toNamed(AppRoute.onboarding);
              },
            )
          ],),
      ),
    );
  }
}