import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/view/screen/homepage.dart';
import 'package:ecomercecourse/view/screen/notification.dart';
import 'package:ecomercecourse/view/screen/settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

abstract class HomeScreenController extends GetxController{
changepage(int currentpage);
}
class HomescreenControllerImp extends HomeScreenController{
  int currentpage = 0;
  List<Widget> listpage = [
  HomePage(),
  NotificationView(),
  Settings(),
  Center(child: Icon(Icons.star,size: 50,color: AppColor.orange1  ,),),
  ];
  List bottomappbar = [
    {
      "title" : "Home",
      "icon" : Icons.home_max_outlined
    },
    {
      "title" : "ca",
      "icon" : Icons.notification_add_outlined
    },
    {
      "title" : "Settings",
      "icon" : Icons.settings_outlined
    },
    {
      "title" : "Profile",
      "icon" : Icons.person_off_outlined
    }
  ];
  @override
  changepage(int i) {
    currentpage = i;
    update();
  }

}