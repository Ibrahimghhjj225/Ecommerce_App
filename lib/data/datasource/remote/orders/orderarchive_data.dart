import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class OrdersArchiveData {
  Crud crud;
  OrdersArchiveData(this.crud);
  getData(String userid) async {
    var response = await crud.posttData(AppLink.ordersachive, {"id": userid});
    return response.fold((l) => l, (r) => r);
  }
}
