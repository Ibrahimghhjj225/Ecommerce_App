import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomercecourse/controller/favorite/favorite_controller.dart';
import 'package:ecomercecourse/controller/home/items_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/constant/image_assets.dart' show AppImageAsset;
import 'package:ecomercecourse/core/functions/translatedatabase.dart';
import 'package:ecomercecourse/data/models/homemodel/itemsmodel.dart';
import 'package:ecomercecourse/linkapi.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get/state_manager.dart';
/*
class CustonListItems extends GetView<ItemsControllerImp> {
  final ItemsModel itemsModel;
  
  const CustonListItems({super.key, required this.itemsModel});

  @override
  Widget build(BuildContext context) {
    
            return    InkWell(
              onTap: (){controller.goToPageProductDetails(itemsModel);},
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        //hero تضاف لصفحة البداية وصفحة النهاية ومهمتها عمل animation
                      Hero(tag:"${itemsModel.itemsId}", 
                      child: CachedNetworkImage(imageUrl: "${AppLink.imagesItems}/${itemsModel.itemsImage}".trim(),
                      height: 100,
                      fit: BoxFit.cover,
                      ),),
                     Text(translateDatabase(itemsModel.itemsNameAr, itemsModel.itemsName),style: TextStyle(color: AppColor.black,fontSize: 16,fontWeight: FontWeight.bold),),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Rating 3.5",textAlign: TextAlign.center,),
                          Container(
                            alignment: Alignment.bottomCenter,
                            child: Row(
                              children: [
                                ...List.generate(5, (index){
                                 return Icon(Icons.star,size: 14,);
                                })
                              ],
                            ),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${itemsModel.itemsPrice}\$",style: const TextStyle(color: AppColor.blue,fontSize: 16,fontWeight: FontWeight.bold,fontFamily: "sans"),),
                          GetBuilder<FavoriteController>(builder: (controller)=>  IconButton(
                            onPressed: (){
                              if(controller.isFavorite[itemsModel.itemsId] == "1"){
                                controller.setFavorite(itemsModel.itemsId, "0");
                                controller.removeFavorite(itemsModel.itemsId!);
                              }else{
                                controller.setFavorite(itemsModel.itemsId, "1");
                                controller.addFavorite(itemsModel.itemsId!);
                              }
                            },
                           icon: controller.isFavorite[itemsModel.itemsId] == "1" ?  
                           Icon(Icons.favorite,color: AppColor.blue,)
                           : Icon(Icons.favorite_outline_outlined,color: AppColor.blue,)
                           ))
                        ],
                      )
                                        ],
                      
                                        ),
                    ),
                  )
                  );
            
  }
}*/
class CustomListItems extends GetView<ItemsControllerImp> {
  final ItemsModel itemsModel;
  // final bool active;
  const CustomListItems({Key? key, required this.itemsModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          controller.goToPageProductDetails(itemsModel);
        },
        child: Card(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      //for animation (Hero)
                      Hero(
                        tag: "${itemsModel.itemsId}",
                        child: CachedNetworkImage(
                          imageUrl:
                             // AppLink.imagesItems + "/" + itemsModel.itemsImage!,
                             "${AppLink.imagesItems}/${itemsModel.itemsImage}",
                          height: 100,
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                          translateDatabase(
                              itemsModel.itemsNameAr, itemsModel.itemsName),
                          style: const TextStyle(
                              color: AppColor.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                              
                     /* Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Rating 3.5 ", textAlign: TextAlign.center),
                          Container(
                            alignment: Alignment.bottomCenter,
                            height: 22,
                            child: Row(
                              children: [
                                ...List.generate(
                                    3,
                                    (index) => const Icon(
                                          Icons.star,
                                          size: 15,
                                        ))
                              ],
                            ),
                          )
                        ],
                      ),*/
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${
                           //
                           // itemsModel.itemspricediscount
                           itemsModel.itemsCount
                            } \$",
                              style: const TextStyle(
                                  color: AppColor.blue1,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "sans")),
                          GetBuilder<FavoriteController>(
                              builder: (controller) => IconButton(
                                  onPressed: () {
                                    if (controller.isFavorite[itemsModel.itemsId] ==
                                        "1") {
                                      controller.setFavorite(
                                          itemsModel.itemsId, "0");
                                      controller
                                          .removeFavorite(itemsModel.itemsId!);
                                    } else {
                                      controller.setFavorite(
                                          itemsModel.itemsId, "1");
                                      controller.addFavorite(itemsModel.itemsId!);
                                    }
                                  },
                                  icon: Icon(
                                    controller.isFavorite[itemsModel.itemsId] == "1"
                                        ? Icons.favorite
                                        : Icons.favorite_border_outlined,
                                    color: AppColor.blue1,
                                  )))
                        ],
                      )
                    ]),
              ),
           // ignore: unrelated_type_equality_checks
           if (itemsModel.itemsDiscount != 0)   Positioned(
                top: 4,
                left: 4,
                child: Image.asset(AppImageAsset.onBoardingImageOne , width: 40,))
            ],
          ),
        ));
  }
}






























// logical thinking

  // GetBuilder<FavoriteController>(
  //                         builder: (controller) => IconButton(
  //                             onPressed: () {
  //                                 if (controller.isFavorite[itemsModel.itemsId] == "1" ) {
  //                                   controller.setFavorite(
  //                                       itemsModel.itemsId, "0");
  //                                 } else {
  //                                   controller.setFavorite(
  //                                       itemsModel.itemsId, "1");
  //                                 }
  //                             },
  //                             icon: Icon(
  //                               controller.isFavorite[itemsModel.itemsId] == "1"
  //                                   ? Icons.favorite
  //                                   : Icons.favorite_border_outlined,
  //                               color: AppColor.primaryColor,
  //                             )))