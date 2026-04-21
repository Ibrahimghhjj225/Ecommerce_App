import 'package:ecomercecourse/controller/home/homescreen_controller.dart';
import 'package:ecomercecourse/view/widget/home/custombuttomappbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class CustomBottomAppBarHome extends StatelessWidget{
  const CustomBottomAppBarHome({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomescreenControllerImp());
    return  GetBuilder<HomescreenControllerImp>(builder: (controller)=>
    BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 10,
        child: Expanded(
          child: Row(
          children: [
            ...List.generate(controller.listpage.length + 1, (index){
              int i = index > 2 ? index -1 : index ;
              return index == 2 ? const Spacer() :
            Expanded(
              child: MaterialButtonHome(icon: controller.bottomappbar[i]['icon'],
                  text: controller.bottomappbar[i]['title'],
                  onPressed: (){controller.changepage(i);},
                  active: controller.currentpage == i ? true : false,
                  ),
            );
            }
            
                )
            /*
            Row(
              children: [
          
                
                MaterialButtonHome(icon: Icons.home_outlined,
                text: "Home",
                onPressed: (){controller.changepage(0);},
                active: controller.currentpage == 0 ? true : false,
                ),
                MaterialButtonHome(icon: Icons.settings_outlined,
                text: "Settings",
                onPressed: (){controller.changepage(1);},
                active:  controller.currentpage == 1 ? true : false
                )
              ],
            ),
            Spacer(),
            Row(
              children: [
                MaterialButtonHome(icon: Icons.person_2_outlined,
                text: "Profile",
                onPressed: (){controller.changepage(2);},
                active: controller.currentpage == 2 ? true : false,
                ),
                MaterialButtonHome(icon: Icons.favorite_outline_outlined,
                text: "Favorite",
                onPressed: () => controller.changepage(3),
                active: controller.currentpage == 3 ? true : false ,
                )
              ],
            )
          */
          ],
                ),
        ),
      )
    );
  }
}