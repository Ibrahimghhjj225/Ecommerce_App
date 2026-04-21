import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';
class CheckoutData {
  Crud crud ;
  CheckoutData(this.crud);
  checkout(Map data) async {
    var response = await crud.posttData(AppLink.checkout, data);
    // null => return
    return  response.fold((l) => l, (r) => r);
  }
}