import 'package:ecomercecourse/controller/cart/cart_controller.dart';
import 'package:ecomercecourse/controller/favorite/favorite_controller.dart';
import 'package:ecomercecourse/controller/home/items_controller.dart';
import 'package:get/get.dart';

import '../core/class/crud.dart';

class InitialBindigs extends Bindings{
  @override
  void dependencies() {
    Get.put(Crud());
    Get.lazyPut(() => ItemsControllerImp());
    Get.lazyPut(() => FavoriteController());
    Get.lazyPut(() => CartController());
  }

}