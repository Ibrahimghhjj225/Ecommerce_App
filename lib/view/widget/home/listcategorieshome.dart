import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomercecourse/controller/home/homepage_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/functions/translatedatabase.dart';
import 'package:ecomercecourse/data/models/homemodel/categoriesmodel.dart';
import 'package:ecomercecourse/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
class ListCategoriesHome extends GetView<HomeControllerImp> {
  const ListCategoriesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection:Axis.horizontal,
                  separatorBuilder: (context, index)=>SizedBox(width: 15,),
                  itemCount: controller.categories.length,
                  itemBuilder: (context,index)=>
                 Categories(
                  i:index,
                  categoriesmodel: CategoriesModel.fromJson(controller.categories[index]))
                  ),
              );
  }
}
class Categories extends GetView<HomeControllerImp> {
  final  CategoriesModel categoriesmodel;
  final int i;
  const Categories({super.key, required this.i , required this.categoriesmodel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
           onTap: (){
            controller.gotoitems(controller.categories , i , categoriesmodel.categoriesId.toString());
           },
      child: Column(
                    children: [
                   Container(
                   // padding: EdgeInsets.symmetric(horizontal: 10),
                    height: 70,
                    width: 80,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 23, 234, 146),
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child:CachedNetworkImage(imageUrl:"${AppLink.imagescategories}/${categoriesmodel.categoriesImage}".trim(),fit: BoxFit.fill,)
                    //Image.network("${AppLink.imagescategories}/${categoriesmodel.categoriesImage}") ,
                  ),
                  Text("${translateDatabase(categoriesmodel.categoriesNameAr, categoriesmodel.categoriesName)}",
                  style: const TextStyle(fontSize: 13,color: AppColor.black),
                  )
                    ],
                  ),
    );
  }
}