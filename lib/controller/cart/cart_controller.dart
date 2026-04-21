import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/cart/cart_data.dart';
import 'package:ecomercecourse/data/models/homemodel/cartview_model.dart';
import 'package:ecomercecourse/data/models/homemodel/coupon_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';


class CartController extends GetxController{
  late StatusRequest statusRequest;
  CartData cartData = CartData(Get.find());
  MyService myService = Get.find();
  List<CartModel> data = [];
  double priceorders = 0.0;
  int totalcountitems = 0;
  TextEditingController? controllercoupon;
  CouponModel? couponModel;
  int? discountcoupon = 0;
  String? couponname;
  String? couponid;

//============================
  addCart(String itemsid) async {
  statusRequest = StatusRequest.loading;
  update();
  var response = await cartData.addCart(myService.sharedpreferences.getString("id")!, itemsid);
  print("+++++++++++=Controller $response");
  statusRequest = handlingData(response);
  if(StatusRequest.success == statusRequest){
    if(response['status'] == "success"){
      Get.rawSnackbar(title: "اشعار" , messageText: Text("تم اضافة المنتج الى السلة"));
    }else{
      statusRequest = StatusRequest.failure;
    }
  }
  update();
  }

//================================
  removeCart(String itemsid) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.removeCart(myService.sharedpreferences.getString("id")! , itemsid);
    print("==============Controller $response");
    statusRequest = handlingData(response);
    if(StatusRequest.success == statusRequest){
      if(response['status'] == "success"){
         Get.rawSnackbar(title: "اشعار" , messageText: const Text("تم حذف المنتج من السلة"));
      }else{
        statusRequest = StatusRequest.failure;
      }
      update();
    }}
    

//===========================
  
  goToPageCheckout(){
      if(data.isEmpty)
      //return لكي لا ينقلني الى الصفحة نهائيا
     return Get.snackbar("تنبيه", "السلة فارغة");
      Get.toNamed(AppRoute.checkout , arguments: {
        "couponid":couponid ?? "0",
        "priceorder":priceorders.toString(),
        "discountcoupon": discountcoupon.toString()
      });
    }
  view(){

  }

  //=========================
  @override
  void onInit() {
    viewCart();
    controllercoupon = TextEditingController();
    super.onInit();
  } 

  //============================
  
  /*
  getcountitemsincart(String itemsid) async {
    statusRequest = StatusRequest.loading;
    var response = await cartData.getCountItems(myService.sharedpreferences.getString("id")! , itemsid);
    print("==============Controller $response");
    statusRequest = handlingData(response);
    if(StatusRequest.success == statusRequest){
      if(response['status'] == "success"){
        int countItems = 0;
         countItems = int.parse(response['data']);
         print("/////////////////////////////$countItems");
         return countItems;
      }else{
        statusRequest = StatusRequest.failure;
      }
    }

  }*/
  Future<int> getcountitemsincart(String itemsid) async {
  statusRequest = StatusRequest.loading;
  update();
  var response = await cartData.getCountItems(myService.sharedpreferences.getString("id")!, itemsid);
  print("==============Controller $response");
  statusRequest = handlingData(response);
  if (statusRequest == StatusRequest.success) {
    if (response['status'] == "success") {
      int countItems = int.parse(response['data'].toString());
      print("/////////////////////////////$countItems");
      return countItems;
    }
  }
  return 0; // مهم جداً
}

/*
  viewCart() async {

  statusRequest = StatusRequest.loading;
  update();

  var response = await cartData.viewcart(
      myService.sharedpreferences.getString("id")!);

  print("==============Controller $response");

  statusRequest = handlingData(response);

  if (statusRequest == StatusRequest.success) {

    if (response['status'] == "success") {

      data.clear();

     // List dataresponse = response['datacart'];
     List dataresponse = response['datacart'] ?? [];

      data.addAll(dataresponse.map((e) => CartModel.fromJson(e)));

      totalcountitems = int.parse(response['countprice']['totalcount']);

      priceorders =
          double.parse(response['countprice']['totalprice'].toString());

    } else {

      statusRequest = StatusRequest.failure;

    }

  }

  update();
}*/
viewCart() async {
  statusRequest = StatusRequest.loading;
  update();
  var response = await cartData.viewcart(myService.sharedpreferences.getString("id")!);
  print("==============Controller $response");
  statusRequest = handlingData(response);
  if (statusRequest == StatusRequest.success) {
    if (response['status'] == "success") {
      data.clear();
      // فحص datacart
      if (response['datacart'] != null &&
          response['datacart']['status'] == "success") {
        List dataresponse = response['datacart']['data'];
        data.addAll(dataresponse.map((e) => CartModel.fromJson(e)));
      }
      // فحص countprice
      if (response['countprice'] != false) {
        totalcountitems = int.tryParse(response['countprice']['totalcount'].toString()) ?? 0;
        priceorders = double.tryParse(response['countprice']['totalprice'].toString()) ?? 0.0;
      } else {
        totalcountitems = 0;
        priceorders = 0.0;
      }
    } else {
      statusRequest = StatusRequest.failure;
    }
  }
  update();
}
/*
viewCart() async {

  statusRequest = StatusRequest.loading;
  update();

  var response = await cartData.viewcart(
      myService.sharedpreferences.getString("id")!);

  print("==============Controller $response");

  statusRequest = handlingData(response);

  if (statusRequest == StatusRequest.success) {

    if (response['status'] == "success") {

      data.clear();

      List dataresponse = response['datacart'] ?? [];

      data.addAll(dataresponse.map((e) => CartModel.fromJson(e)));

      totalcountitems = int.tryParse(
              response['countprice']['totalcount'].toString()) ??
          0;

      priceorders = double.tryParse(
              response['countprice']['totalprice'].toString()) ??
          0.0;

    } else {

      statusRequest = StatusRequest.failure;

    }

  }

  update();
}*/
  checkcoupon() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await cartData.checkcoupon(controllercoupon!.text);
    print("==============Controller $response");
    statusRequest = handlingData(response);
    if(StatusRequest.success == statusRequest){
      if(response['status'] == "success"){
         Map<String , dynamic> datacoupon = response['data'];
         couponModel = CouponModel.fromJson(datacoupon);
         discountcoupon = int.parse(couponModel!.couponDiscount.toString());
         couponname = couponModel!.couponName;
         couponid = couponModel!.couponId.toString();
      }else{
       // statusRequest = StatusRequest.failure;
       discountcoupon = 0;
       couponname = null;
       couponid = null;
       Get.snackbar("Warning", "Coupon Not Valid");
      }
      update();
    }
    
  //==============
  
}
resetVarCart(){
    totalcountitems = 0;
    priceorders = 0.0;
    data.clear();
  }
  refreshPage() {
    resetVarCart();
    viewCart(); // جلب بيانات السلة مرة أخرى
  }
  // ignore: unused_element
  getendprice(){
      return (priceorders - priceorders*discountcoupon!/100);
    }
}