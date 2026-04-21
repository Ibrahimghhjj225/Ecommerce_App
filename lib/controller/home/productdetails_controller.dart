import 'package:ecomercecourse/controller/cart/cart_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/data/models/homemodel/itemsmodel.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';

abstract class ProductDetailsController extends GetxController {

}
class ProductDetailsControllerImp extends ProductDetailsController{
  CartController cartController = Get.find();
  late ItemsModel itemsModel;
  late StatusRequest statusRequest;
  int countItems = 0;
  List subItems = [{
    "name":"red",
    "id"  :'1',
    "active":'1'
  },
  {
    "name":"red",
    "id"  :'2',
    "active":"0"
  },
  {
    "name":"green",
    "id"  :'3',
    "active":'1'
  },
  {
    "name":"red",
    "id"  :'4',
    "active":'0'
  },
  ];

  /*
  initialData() async{
    statusRequest = StatusRequest.loading;
   itemsModel = Get.arguments['itemsModel'];
   countItems = await cartController.getcountitemsincart(itemsModel.itemsId!.toString());
   statusRequest = StatusRequest.success;
   update();
  }
  */
  initialData() async {

  statusRequest = StatusRequest.loading;

  if (Get.arguments != null) {
    itemsModel = Get.arguments['itemsModel'];
  }

  countItems = await cartController.getcountitemsincart(
      (itemsModel.itemsId ?? 0).toString());

  statusRequest = StatusRequest.success;

  update();
}

  add(){
    cartController.addCart(itemsModel.itemsId!.toString());
    countItems++;
    update();
  }
  remove(){
    cartController.removeCart(itemsModel.itemsId!.toString());
    if(countItems > 0){
      countItems--;
      update();
    }
  }
  @override
  
  void onInit() {
    initialData();
    //لا يوجد لها داعي لانا استدعيناها في initialdata  ومن ثم في oninit
    //cartController.getCountItems(usersid, itemsid)
    super.onInit();
  }
  goToMyCart(){
    Get.toNamed(AppRoute.cart);
  }
}