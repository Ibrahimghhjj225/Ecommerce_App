import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomercecourse/controller/home/homepage_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/data/models/homemodel/itemsmodel.dart' show ItemsModel;
import 'package:ecomercecourse/linkapi.dart' show AppLink;
import 'package:ecomercecourse/routes.dart';
import 'package:ecomercecourse/view/widget/home/customappbar.dart';
import 'package:ecomercecourse/view/widget/home/customcardhome.dart';
import 'package:ecomercecourse/view/widget/home/customtitlehome.dart';
import 'package:ecomercecourse/view/widget/home/listcategorieshome.dart';
import 'package:ecomercecourse/view/widget/home/listitemshome.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());
    return  GetBuilder<HomeControllerImp>(builder: (controller)=>
      
          Container(
          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
          child: ListView(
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
              controller.statusrequest == StatusRequest.loading ? Center( child: Text("Searching",style: TextStyle(color: AppColor.blue),),) :
              !controller.isSearch ?
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const[
                  CustomCardHome(title: "A summer surprise", body: "Cashback 20%"),
              CustomTitleHome(title: "Categories"),
              ListCategoriesHome(),
              CustomTitleHome(title: "Top Selling"),
              ListItemsHome(),
                ],
              ) 
              : ListItemsSearch(listDataModel: controller.listData)
            ],
          )
      ),
      );
    
  }
}
class ListItemsSearch extends GetView<HomeControllerImp> {
  final List<ItemsModel> listDataModel;
  const ListItemsSearch({super.key,required this.listDataModel});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: listDataModel.length,
      itemBuilder: (context , index){
      return InkWell(
        onTap: (){
          controller.goToPageProductDetails(listDataModel[index]);
        },
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 20),
          child: Card(
            child: Container(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(child: CachedNetworkImage(imageUrl: "${AppLink.imagesItems}/${listDataModel[index].itemsImage}")),
                  Expanded(flex: 2,child: ListTile(
                    title: Text("${listDataModel[index].itemsName}"),
                    subtitle: Text("${listDataModel[index].itemsCat}"),
                  ))
                ],
              ),
            ),
          ),
        ),
      );
      },
    );
  }
}
