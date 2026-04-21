import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/home/search_data.dart';
import 'package:ecomercecourse/data/models/homemodel/categoriesmodel.dart';
import 'package:ecomercecourse/data/models/homemodel/itemsmodel.dart' show ItemsModel;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/datasource/remote/home/home_data.dart';


abstract class HomeController extends SearchMixController{
initialData();
getData();
gotoitems(List categories , int selectedcat , String categoryid);
getDatawhensearch();
}
class HomeControllerImp extends HomeController{
  MyService myservice = Get.find();
  StatusRequest? statusrequest;
  List data = [];
  List categories = [];
  List items = [];
  List itemlist = [];
   late int selectedcat ;
  HomeData homedata = HomeData(Get.find());
  SearchData searchData = SearchData(Get.find());
  List<ItemsModel> listData = [];
  CategoriesModel categoriesModel = CategoriesModel();

  String? username;
  String? id;
  String? email;
  String? phone;
  String? lang;
  
  @override
  initialData(){
    id = myservice.sharedpreferences.getString("id");
    lang = myservice.sharedpreferences.getString('lang');
    username = myservice.sharedpreferences.getString("username");
    email = myservice.sharedpreferences.getString("email");
    phone = myservice.sharedpreferences.getString("phone");
  }
  @override
  getData()async {
    statusrequest = StatusRequest.loading;
    update();
    var response = await homedata.getData();
    print("============================controller $response");
    statusrequest = handlingData(response);
    if(StatusRequest.success == statusrequest){
      if(response['status'] == "success"){
        categories.addAll(response['categories']['data']);
       // items.addAll(response['items']);
        items = response['items']['data'];

itemlist = items;

      }else{
        statusrequest = StatusRequest.failure;
      }
    }
    update();
  }
  
  @override
  void onInit() {
    search = TextEditingController();
    
    getData();
    initialData();
    super.onInit();
  }
  
  @override
  gotoitems( categories , selectedcat , categoryid) {
    Get.toNamed(AppRoute.items , arguments: {
      "categories" : categories,
      "selectedcat": selectedcat,
      "catid" : categoryid
    });
  }
  @override
  goToPageProductDetails(itemsModel) {
    Get.toNamed("/productdetails", arguments: {"itemsModel": itemsModel});
  }
}

class SearchMixController extends GetxController{
TextEditingController? search;
  bool isSearch = false;
   StatusRequest? statusrequest;
   SearchData searchData = SearchData(Get.find());
   List<ItemsModel> listData = [];
  

  // get listpage => null;

  //get currentpage => null;

  checkSearch(val){
  if(val == ""){
    statusrequest = StatusRequest.none;
    isSearch = true;
  }
  update();
  }
  onSearchItems(){
    isSearch = true;
    getDatawhensearch();
    update();
  }
  @override
   getDatawhensearch()async {
    statusrequest = StatusRequest.loading;
    update();
    var response = await searchData.searchItems(search!.text);
    print("============================controller $response");
    statusrequest = handlingData(response);
    if(StatusRequest.success == statusrequest){
      listData.clear();
      if(response['status'] == "success"){
        List responseData = response['data'];
        listData.addAll(responseData.map((e)=>ItemsModel.fromJson(e)));
      }else{
        statusrequest = StatusRequest.failure;
      }
    }
    update();
  }
}

/*
import 'package:ecommercecourse/core/class/statusrequest.dart';
import 'package:ecommercecourse/core/constant/routes.dart';
import 'package:ecommercecourse/core/functions/handingdatacontroller.dart';
import 'package:ecommercecourse/core/services/services.dart';
import 'package:ecommercecourse/data/datasource/remote/home_data.dart';
import 'package:get/get.dart';

abstract class HomeController extends GetxController {
  initialData();
  getdata();
  goToItems(List categories, int selectedCat, String categoryid);
}

class HomeControllerImp extends HomeController {
  MyServices myServices = Get.find();

  String? username;
  String? id;
  String? lang;

  HomeData homedata = HomeData(Get.find());

  // List data = [];
  List categories = [];
  List items = [];
  // List items = [];

  late StatusRequest statusRequest;

  @override
  initialData() {
    // myServices.sharedPreferences.clear() ; 
    lang = myServices.sharedPreferences.getString("lang");
    username = myServices.sharedPreferences.getString("username");
    id = myServices.sharedPreferences.getString("id");
  }

  @override
  void onInit() {
    getdata();
    initialData();
    super.onInit();
  }

  @override
  getdata() async {
    statusRequest = StatusRequest.loading;
    var response = await homedata.getData();
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        categories.addAll(response['categories']);
        items.addAll(response['items']);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  goToItems(categories, selectedCat, categoryid) {
    Get.toNamed(AppRoute.items, arguments: {
      "categories": categories,
      "selectedcat": selectedCat,
      "catid": categoryid
    });
  }
}

*/