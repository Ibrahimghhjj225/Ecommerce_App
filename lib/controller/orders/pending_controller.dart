import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/orders/orderpending_data.dart';
import 'package:ecomercecourse/data/models/orders_model.dart';
import 'package:get/get.dart';

class OredrsPendingController extends GetxController{
  OrdersPendingData pendingdata = OrdersPendingData(Get.find());
  List<OrdersModel> data = [];
  late OrdersModel listdata;
  late StatusRequest statusRequest;
  MyService myService = Get.find();
  String printTypeOrder(String val){
  if(val == "0"){
  return "Delivery";}
  else{
    return "Recive";
  }
  }
  printPaymentMethod(String val){
if(val == "0"){
  return "Cash on delivery";}
  else{
    return "Payment Card";
  }
  }
  printOrderStatus(String val){
    if(val == "0"){
  return "Await  approval";}
  else if (val == "1"){
    return "Prepare";
  }else if(val == "2"){
    return "On the way";
  }else{
    return "Archive";
  }
  }
  goToOrderDetails(){
    Get.toNamed(AppRoute.orderdetails,arguments: {
      "ordersmodel":listdata
    });
  }
  getpendingoredrs() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await pendingdata.getData(myService.sharedpreferences.getString("id")!);
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      // Start backend
      if (response['status'] == "success") {
        List listdata = response['data'];
        data.addAll(listdata.map((e)=>OrdersModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
      // End
    }
    update();
  }
  refreshorder(){
    getpendingoredrs();
  }
  @override
  void onInit() {
    getpendingoredrs();
    super.onInit();
  }
}