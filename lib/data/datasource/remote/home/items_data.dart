import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class ItemsData{
  Crud crud;
  ItemsData(this.crud);
  getData(String usersid , String id) async{
    var response = await crud.posttData(AppLink.items, { "usersid" : usersid , "categoryid" : id });
    return response.fold((l)=>l, (r)=>r);
  }
}