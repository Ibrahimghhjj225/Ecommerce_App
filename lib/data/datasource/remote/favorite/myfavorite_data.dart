import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class MyfavoriteData {
  Crud crud;
  MyfavoriteData(this.crud);
  getData(String id) async {
    var response = await crud.posttData(AppLink.myfavorite, {"id":id});
    return response.fold((l)=>l, (r)=>r);
  }
  deleteFromFavorite(String id) async {
    var response = await crud.posttData(AppLink.deletefromfavorite, {"id":id});
    return response.fold((l)=>l, (r)=>r);
  }
}