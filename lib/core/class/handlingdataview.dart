import 'package:flutter/material.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/image_assets.dart';
import 'package:lottie/lottie.dart';
class HandlingDataView extends StatelessWidget {
  final StatusRequest statusrequest;
  final Widget widget;
  const HandlingDataView({super.key, required this.statusrequest, required this.widget, required StatusRequest statusRequest,});

  @override
  Widget build(BuildContext context) {
    return
      statusrequest == StatusRequest.loading ?
      Center(child: Lottie.asset(AppImageAsset.image1lottie,width: 250,height: 250)) :
      statusrequest == StatusRequest.offlinefailure ?
      Center(child: Lottie.asset(AppImageAsset.image1lottie,repeat: false//للتكرار
      )) :
      statusrequest == StatusRequest.serverfailure ?
      Center(child: Lottie.asset(AppImageAsset.image1lottie)) :
      statusrequest == StatusRequest.failure ?
      Center(child: Lottie.asset(AppImageAsset.image1lottie)) :
      widget;

  }
}
