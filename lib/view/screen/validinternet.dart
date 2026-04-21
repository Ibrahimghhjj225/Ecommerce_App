import 'package:flutter/material.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class ValidInternet extends StatelessWidget {
  const ValidInternet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("45".tr,style: TextStyle(fontSize: 20),),
              Icon(Icons.add_alert_outlined,color: AppColor.red,)
            ],
          )
      ),
    );
  }
}