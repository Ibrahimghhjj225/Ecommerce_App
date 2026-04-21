import 'package:cached_network_image/cached_network_image.dart' show CachedNetworkImage;
import 'package:ecomercecourse/controller/favorite/myfavorite_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart' show AppColor;
import 'package:ecomercecourse/core/functions/translatedatabase.dart';
import 'package:ecomercecourse/data/models/homemodel/myfavoritemodel.dart';
import 'package:ecomercecourse/linkapi.dart' show AppLink;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListMyFavoriteItems extends GetView<MyfavoriteControllerImp> {
   final MyFavoriteModel favoriteModel;
  const CustomListMyFavoriteItems({super.key,required this.favoriteModel});

  @override
  Widget build(BuildContext context) {
   // Get.put(MyfavoriteControllerImp());
    return InkWell(
              onTap: (){
               // controller.gotoproductdetails(itemsModel);
                },
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        //hero تضاف لصفحة البداية وصفحة النهاية ومهمتها عمل animation
                      Hero(tag:"${favoriteModel.itemsId}", 
                      child: CachedNetworkImage(imageUrl: "${AppLink.imagesItems}/${favoriteModel.itemsImage}".trim(),
                      height: 100,
                      fit: BoxFit.cover,
                      ),),
                     Text(translateDatabase(favoriteModel.itemsNameAr, favoriteModel.itemsName),style: TextStyle(color: AppColor.black,fontSize: 16,fontWeight: FontWeight.bold),),
                     /* Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      ),*/
                     Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${favoriteModel.itemsPrice}\$",style: const TextStyle(color: AppColor.blue,fontSize: 16,fontWeight: FontWeight.bold,fontFamily: "sans"),),
                          IconButton(onPressed: (){
                           // controller.deleteFromFavorite(favoriteModel.favoriteId!);
                          },
                           icon: Icon(Icons.delete_forever_outlined)),
                          /*GetBuilder<FavoriteController>(builder: (controller)=>  IconButton(
                            onPressed: (){
                              if(controller.isFavorite[itemsModel.itemsId] == "1"){
                                controller.setFavorite(itemsModel.itemsId, "0");
                                controller.removeFavorite(itemsModel.itemsId);
                              }else{
                                controller.setFavorite(itemsModel.itemsId, "1");
                                controller.addFavorite(itemsModel.itemsId);
                              }
                            },
                           icon: controller.isFavorite[itemsModel.itemsId] == "1" ?  
                           Icon(Icons.favorite,color: AppColor.blue,)
                           : Icon(Icons.favorite_outline_outlined,color: AppColor.blue,)
                           ))*/
                        ],
                      )
                                        ],
                      
                                        ),
                    ),
                  )
                  );
  }
}

class FavoriteModel {
}