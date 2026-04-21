import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class FavoriteData {
  Crud crud ;
  FavoriteData(this.crud);
  favoriteAdd(String usersid , int itemsid) async {
    var response = await crud.posttData(AppLink.favoriteAdd, {"usersid": usersid , "itemsid" : itemsid});
    return response.fold((l)=>l, (r)=>r);

  }
  favoriteDelete(String usersid , int itemsid) async{
    var response = await crud.posttData(AppLink.favoriteRemove, {"usersid" : usersid , "itemsid" : itemsid});
    return response.fold((l)=>l, (r)=>r);
  }
}