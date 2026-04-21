import 'package:ecomercecourse/controller/favorite/favorite_controller.dart';
import 'package:ecomercecourse/controller/home/items_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart' show AppRoute;
import 'package:ecomercecourse/data/models/homemodel/itemsmodel.dart';
import 'package:ecomercecourse/view/screen/homepage.dart' show ListItemsSearch;
import 'package:ecomercecourse/view/widget/home/customappbar.dart';
import 'package:ecomercecourse/view/widget/items/customlistitem.dart';
import 'package:ecomercecourse/view/widget/items/listcategoriesitems.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
   ItemsControllerImp controller = Get.find();
    FavoriteController controllerFav = Get.find();
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(10),
        child:  ListView(
          children: [
            CustomAppBar(titleappbar: "46".tr,
              onPressedicon: (){},
              onPressedsearch: (){
                controller.onSearchItems();
              },
              mycontroller: controller.search!,
              onChanged: (val){
              controller.checkSearch(val);
              },
              onPressediconFavorite: (){
                Get.toNamed(AppRoute.myfavorite);
              },),
            SizedBox(height: 10,),
            ListCategoriesItems(),
          GetBuilder<ItemsControllerImp>(builder: (controller){
          return   controller.statusRequest == StatusRequest.loading ? 
          !controller.isSearch ?
          Center(child: Text("Loading..."),) :
          
          Column(
            children: [
             // if(controller.catid != null && controller.selectedCat != null)
              GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
            childAspectRatio: 0.7
            ),
             itemBuilder: (BuildContext context , index){
             // controllerFav.isFavorite[controller.data[index]]['items_id'] = 
              //controller.data[index]['favorite'];
              controllerFav.isFavorite[controller.data[index]
                            ['items_id']] = controller.data[index]['favorite'];
                                     /* controllerFav.setFavorite(
            controller.data[index]['items_id'],
            controller.data[index]['favorite']
          );*/
              return CustomListItems(
                                itemsModel: ItemsModel.fromJson(
                                    controller.data[index]));
                          })
            ],
          )
                      : ListItemsSearch(listDataModel: controller.listData);
                      }
                      )
          
          ],
        ),
        )
    );
  }
}





