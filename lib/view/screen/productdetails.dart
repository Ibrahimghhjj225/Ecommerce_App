import 'package:ecomercecourse/controller/home/productdetails_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/view/widget/productdetails/listsubitems.dart';
import 'package:ecomercecourse/view/widget/productdetails/priceandcount.dart';
import 'package:ecomercecourse/view/widget/productdetails/toppageproductdetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    ProductDetailsControllerImp controller = Get.put(ProductDetailsControllerImp());
    return Scaffold(
      bottomNavigationBar:Container(
        height: 60,
        margin: EdgeInsets.all(10),
        child: MaterialButton(onPressed: (){
          //controller.cartController.refreshPage();
          //controller.goToMyCart();
          Get.toNamed(AppRoute.cart);
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        color: AppColor.blue,
        child: Text("48".tr,style: TextStyle(color: AppColor.white,fontWeight: FontWeight.bold),),
        ),
      ) ,
      body: GetBuilder<ProductDetailsControllerImp>(builder: (controller)=>
       Container(
       // margin: EdgeInsets.symmetric(horizontal: 10),
        child: ListView(
          children: [
          TopPageProductDetails(),
           //Size(width, height)
           const SizedBox(height: 100,),
           Container(
            padding: EdgeInsets.all(20),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${controller.itemsModel.itemsName}",style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColor.blue),),
             const SizedBox(height: 10,),
             PriceAndCount(onAdd: (){
            // controller.add();
             },onRemove: (){
              
             },
             count: "${controller.countItems}",
             price: "${
             // controller.itemsModel.itemspricediscount
             controller.itemsModel.itemsDiscount
              }",),
             const SizedBox(height: 10,),
              Text("${controller.itemsModel.itemsDesc} ${controller.itemsModel.itemsDesc} ${controller.itemsModel.itemsDesc}",
              style: Theme.of(context).textTheme.bodySmall,),
             const SizedBox(height: 10,),
              Text("Color",style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColor.blue),),
              SizedBox(height: 10,),
              SubItemsList(),

            ],
           ),)
          ],
        ),
      ),
      )
    );
  }
}