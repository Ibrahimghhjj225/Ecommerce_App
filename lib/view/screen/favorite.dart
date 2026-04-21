import 'package:ecomercecourse/controller/favorite/myfavorite_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/view/widget/home/customappbar.dart';
import 'package:ecomercecourse/view/widget/myfavorite/customlistmyfavoriteitems.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyFavorite extends StatelessWidget {
  const MyFavorite({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MyfavoriteControllerImp());
    return Scaffold(
      appBar: AppBar(
        title: Text("59".tr,style: TextStyle(color: AppColor.white,fontWeight: FontWeight.bold),),
        centerTitle: true,
        backgroundColor: AppColor.blue,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<MyfavoriteControllerImp>(builder: (controller)=>ListView(
          children: [
           /* CustomAppBar(
             titleappbar: "Find Product",
             onPressedicon: (){}, 
             onPressedsearch: (){}),*/
             SizedBox(height: 20,),
             GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2 , childAspectRatio: 0.7),
              itemCount: controller.data.length,
               itemBuilder: (context , index){
               return CustomListMyFavoriteItems(favoriteModel: controller.data[index]);             
               }
               )
            /* HandlingDataView(statusrequest: controller.statusRequest,
              widget: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
              itemCount: controller.data.length,
               itemBuilder: (context , index){
               return CustomListMyFavoriteItems(favoriteModel: controller.data[index]);             
               }
               )
               )*/
              
          ],
        ),)
      ),
    );
  }
}