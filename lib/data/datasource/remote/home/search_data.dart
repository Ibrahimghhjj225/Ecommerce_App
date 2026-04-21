import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart' show AppLink;

class SearchData{
  Crud crud;
  SearchData(this.crud);
  searchItems( String search) async{
  var response = await crud.posttData(AppLink.searchitems, {"search" : search});
  return response.fold((l)=>l, (r)=>r);
  }
}