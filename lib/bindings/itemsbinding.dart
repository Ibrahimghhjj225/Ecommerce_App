import 'package:ecomercecourse/controller/cart/cart_controller.dart';
import 'package:ecomercecourse/controller/favorite/favorite_controller.dart';
import 'package:ecomercecourse/controller/home/items_controller.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class ItemsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ItemsControllerImp());
    Get.lazyPut(() => FavoriteController());
    Get.lazyPut(() => CartController());
  }
}