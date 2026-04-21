import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';
class OrdersPendingData {
  Crud crud ;
  OrdersPendingData(this.crud);
  getData(String usersid) async {
    var response = await crud.posttData(AppLink.orderspending, {
      "id":usersid
    });
    // null => return
    return  response.fold((l) => l, (r) => r);
  }
}