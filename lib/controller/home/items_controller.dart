import 'package:ecomercecourse/controller/home/homepage_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/home/items_data.dart';
import 'package:ecomercecourse/data/models/homemodel/itemsmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
/*
abstract class ItemsController extends GetxController {
  intialData();
  changeCat(int val, String catval);
  getItems(String categoryid);
  goToPageProductDetails(ItemsModel itemsModel);
}

class ItemsControllerImp extends SearchMixController {
  List categories = [];
  String? catid;
  int? selectedCat;
  ItemsData itemsData = ItemsData(Get.find());
  List data = [];
  late StatusRequest statusRequest;
  MyService myService = Get.find();
  changeCat(val, catval) {
    selectedCat = val;
    catid = catval ;
    //?? !
    getItems(catid ?? "0");
    update();
    
  }

  getItems(String categoryid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await itemsData.getData(myService.sharedpreferences.getString("id")!,categoryid);
    print("999999999999999999999999999999999");
    print(myService.sharedpreferences.getString("id"));
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest ) {
      // Start backend
      if (response['status'] == "success" && response['data'] != null) {
        data.addAll(response['data']);
      } else {
        data = [];
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  goToPageProductDetails(itemsModel) {
    Get.toNamed(AppRoute.productdetails, arguments: {"itemsModel": itemsModel});
  }
  intialData() {
  if (Get.arguments != null) {
    categories = Get.arguments['categories'];
    selectedCat = Get.arguments['selectedcat'];
    catid = Get.arguments['catid'];
  }

  if (catid != null) {
    getItems(catid!);
  } else {
    print("❌ catid is null");
  }
}
   @override
  void onInit() {
    intialData();
    super.onInit();
  }

/*
intialData() {

  if (Get.arguments != null) {

    categories = Get.arguments['categories'] ?? [];
    selectedCat = Get.arguments['selectedcat'] ?? 0;
    catid = Get.arguments['catid'] ?? "0";

  }

  if (catid != null) {
    getItems(catid!);
  }

}*/
}*/

abstract class ItemsController extends GetxController {
  intialData();
  changeCat(int val, String catval);
  getItems(String categoryid);
  goToPageProductDetails(ItemsModel itemsModel);
}

class ItemsControllerImp extends SearchMixController {
  List categories = [];
  String? catid;
  int? selectedCat;

  ItemsData testData = ItemsData(Get.find());

  List data = [];

  late StatusRequest statusRequest;

  MyService myServices = Get.find();

  @override
  void onInit() {
     search = TextEditingController();
    intialData();
    super.onInit();
  }

  @override
  intialData() {
    categories = Get.arguments['categories'];
    selectedCat = Get.arguments['selectedcat'];
    catid = Get.arguments['catid'];
    getItems(catid!);
  }

  @override
  changeCat(val, catval) {
    selectedCat = val;
    catid = catval;
    getItems(catid!);
    update();
  }

  @override
  getItems(categoryid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    var response = await testData.getData(
        categoryid, myServices.sharedpreferences.getString("id")!);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }

  @override
  goToPageProductDetails(itemsModel) {
    Get.toNamed("productdetails", arguments: {"itemsmodel": itemsModel});
  }
}

