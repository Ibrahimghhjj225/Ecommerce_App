import 'package:ecomercecourse/controller/home/items_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/functions/translatedatabase.dart';
import 'package:ecomercecourse/data/models/homemodel/categoriesmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class ListCategoriesItems extends GetView<ItemsControllerImp> {
  const ListCategoriesItems({super.key});

  @override
  Widget build(BuildContext context) {
   // Get.put(ItemsControllerImp());
    return SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection:Axis.horizontal,
                  separatorBuilder: (context, index)=>SizedBox(width: 10,),
                  itemCount: controller.categories.length,
                  itemBuilder: (context,index)=>
                 CategoriesItems(
                  i:index,
                  categoriesmodel: CategoriesModel.fromJson(controller.categories[index]))
                  ),
              );
  }
}
class CategoriesItems extends GetView<ItemsControllerImp> {
  final  CategoriesModel categoriesmodel;
  final int? i;
  const CategoriesItems({super.key, required this.categoriesmodel , required this.i});

  @override
  Widget build(BuildContext context) {
    return InkWell(
           onTap: (){
           // controller.gotoitems(controller.categories , i!);
           controller.changeCat(i! , categoriesmodel.categoriesId.toString());
           },
      child: Column(
                    children: [
                   
                  GetBuilder<ItemsControllerImp>(builder: (controller)=>Container(
                    padding:  EdgeInsets.symmetric(horizontal: 10),
                    decoration: 
                    controller.selectedCat == i ?
                    BoxDecoration(
                      border: Border(
                        bottom: BorderSide(width: 3,color: AppColor.blue)
                      )
                    ) : null,

                    child: Text(translateDatabase(categoriesmodel.categoriesNameAr, categoriesmodel.categoriesName),
                    style: const TextStyle(fontSize: 20,color: AppColor.grey),
                    ),
                  ))
                    ],
                  ),
    );
  }
}