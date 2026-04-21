import 'package:flutter/cupertino.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/static/static.dart';
import 'package:get/get.dart';

abstract class OnBoardingController extends GetxController{
  next();
  onPageChanged(int index);
}
class OnBoardingControllerImp extends OnBoardingController{
  int currentpage = 0 ;
  late PageController pageController;
  MyService myservice = Get.find();
  @override
  next() {
    currentpage++;
    if(currentpage> onBoardingList.length -1){
      myservice.sharedpreferences.setString("step", "1");
      Get.offAllNamed(AppRoute.login);
    }else {
      pageController.animateToPage(currentpage, duration: Duration(milliseconds: 3), curve: Curves.easeInOut);
    }}

  @override
  onPageChanged(int index) {
    currentpage = index;
    update();
  }
  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }

}