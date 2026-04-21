import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomercecourse/controller/home/homepage_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/data/models/homemodel/itemsmodel.dart';
import 'package:ecomercecourse/linkapi.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ListItemsHome extends GetView<HomeControllerImp> {
  const ListItemsHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 200,
              child: ListView.builder(
                itemCount: controller.items.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context , i)=> 
                Items(itemsmodel: ItemsModel.fromJson(controller.items[i]))
              ),
              );
  }
}
class Items extends StatelessWidget {
 final ItemsModel itemsmodel;
  const Items({super.key,required this.itemsmodel});

  @override
  Widget build(BuildContext context) {
    return Stack(
                children: [
                Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                padding: EdgeInsets.symmetric(horizontal: 20 , vertical: 10),
                  child: CachedNetworkImage(imageUrl: "${AppLink.imagesItems}/${itemsmodel.itemsImage}",
                  height: 100,width: 150,)
                  ),
                Container(height: 120,
                width: 200,
                decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                // ignore: deprecated_member_use
                color: AppColor.black.withOpacity(0.3),
                ),
                ),
                Positioned(left: 10,child: Text(itemsmodel.itemsName!,style: TextStyle(color: AppColor.white,fontWeight: FontWeight.bold,fontSize: 17),))
                                ],
              );
  }
}