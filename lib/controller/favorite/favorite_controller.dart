import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/favorite/favorite_data.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
class FavoriteController extends GetxController{
  FavoriteData favoriteData = FavoriteData(Get.find());
  late StatusRequest statusRequest;
  List data = [];
 //
 // MyService myService = MyService();
 MyService myService = Get.find();
  // key => id items
  // value => 0 or 1
  Map isFavorite = {};
  setFavorite(id , val){
   isFavorite[id] = val;
   update();
  }
  addFavorite(int itemsId) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await favoriteData.favoriteAdd(myService.sharedpreferences.getString("id")!, itemsId);
    print("===========================$response");
    statusRequest = handlingData(response);
    if(StatusRequest.success == statusRequest){
      if(response['status'] == 'success'){
        Get.rawSnackbar(title: "اشعار" , messageText: const Text("تم اضافة المنتج الى المفضلة"));
       // data.addAll(response['data']);
      }else{
        statusRequest = StatusRequest.failure;
      }
    }
  }

  removeFavorite(int itemsId) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await favoriteData.favoriteDelete(myService.sharedpreferences.getString("id")!, itemsId);
    print("============================$response");
    statusRequest = handlingData(response);
    if(StatusRequest.success == statusRequest){
      if(response['status'] == "success"){
        Get.rawSnackbar(title: "اشعار" , messageText: const Text("تم حذف المنتج من المفضلة"));
        //data.addAll(response['data']);
      }else{
        statusRequest = StatusRequest.failure;
      }
    } 
  }  
}