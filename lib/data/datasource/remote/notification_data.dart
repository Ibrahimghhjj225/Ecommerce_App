import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';
class NotificationData {
  Crud crud ;
  NotificationData(this.crud);
  getData(String id) async {
    var response = await crud.posttData(AppLink.notification, {"id":id});
    // null => return
    return  response.fold((l) => l, (r) => r);
  }
}