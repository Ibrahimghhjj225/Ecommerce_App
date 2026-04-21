import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/address_data.dart';
import 'package:ecomercecourse/data/datasource/remote/cart/checkout_data.dart';
import 'package:ecomercecourse/data/models/homemodel/address_model.dart';
import 'package:get/get.dart';

class CheckoutController extends GetxController{
  AddressData addressData = Get.put(AddressData(Get.find()));
  CheckoutData checkoutData = Get.put(CheckoutData(Get.find()));
  MyService myService = Get.find();
  StatusRequest statusRequest = StatusRequest.none;
  String? paymentMethod;
  String? deliveryType;
  String addressid = "0";
  late String  couponid;
  late String priceorder;
  late String coupondiscount;
  List<AddressModel> dataAddress = [];
  choosePaymentMethod(String val){
  paymentMethod = val;
  update();
  }
  chooseDeliveryType(String val){
    deliveryType = val;
    update();
  }
  chooseShippingAddress(String val){
    addressid = val;
    update();
  }
  getShippingAddress() async {
    statusRequest = StatusRequest.loading;
    var response = await addressData.GetData(myService.sharedpreferences.getString("id")!);
    print("***********************$response");
    statusRequest = handlingData(response);
    if(StatusRequest.success == statusRequest){
      if(response['status'] == "success"){
      List listdata = response['data'];
      dataAddress.addAll(listdata.map((e)=>AddressModel.fromJson(e)));
      }else{
        statusRequest = StatusRequest.failure;
      }
    }update();
  }
  checkout() async {
    if(paymentMethod == null) return Get.snackbar("Error", "Please select a payment method");
    if(deliveryType == null) return Get.snackbar("Error", "Please select a order type");
    statusRequest = StatusRequest.loading;
    update();
    Map data = {
      "usersid": myService.sharedpreferences.getString("id"),
      "addressid":addressid.toString() ,
      "orderstype":deliveryType.toString(),
      "pricedelivery":"10" ,
      "ordersprice":priceorder ,
      "couponid":couponid ,
      "coupondiscount":coupondiscount.toString(),
      "paymentmethod":paymentMethod.toString() ,
    };
    var response = await checkoutData.checkout(data);
    print("***********************$response");
    statusRequest = handlingData(response);
    if(StatusRequest.success == statusRequest){
      if(response['status'] == "success"){
      print("success");
      Get.offAllNamed(AppRoute.homepage);
      Get.snackbar("Success", "The order was successfully");
      }else{
        statusRequest = StatusRequest.none;
        Get.snackbar("Error", "Try Again");
      }
    }update();
  }
  @override
  void onInit() {
    couponid = Get.arguments['couponid'];
    priceorder = Get.arguments['priceorder'];
    coupondiscount = Get.arguments['discountcoupon'].toString();

    getShippingAddress();
    super.onInit();
  }
}