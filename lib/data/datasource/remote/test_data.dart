import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';
class TestData {
  Crud crud ;
  TestData(this.crud);
  getData() async {
    var response = await crud.posttData(AppLink.test, {});
    // null => return
    return  response.fold((l) => l, (r) => r);
  }
}