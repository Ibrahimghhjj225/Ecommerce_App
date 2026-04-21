import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomercecourse/controller/home/productdetails_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/linkapi.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class TopPageProductDetails extends GetView<ProductDetailsControllerImp> {
  const TopPageProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return  Stack(
            //لكي لا يختفي جزء من الصورة
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 200,
               // color: AppColor.blue,
                decoration: BoxDecoration(
                  color: AppColor.blue,
                 // borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))
                ),
              ),
              Positioned(
                top: 40.0,
                right: Get.width/8,
                left: Get.width/8,
                child:  Hero(
                  tag: "${controller.itemsModel.itemsId}",
                  child: CachedNetworkImage(imageUrl: "${AppLink.imagesItems}/${controller.itemsModel.itemsImage}" , 
                                height: 250,
                                fit: BoxFit.fill,
                                ),
                ),)
            ],
           );
  }
}