import 'package:ecomercecourse/core/class/crud.dart' show Crud;
import 'package:ecomercecourse/linkapi.dart' show AppLink;

class CartData{
  Crud crud;
  CartData(this.crud);
  addCart(String usersid , String itemsid) async {
    var response = await crud.posttData(AppLink.addcart, {"usersid" : usersid , "itemsid" : itemsid});
    return response.fold((l)=>l, (r)=>r);
  }
  removeCart(String usersid , String itemsid) async {
    var response = await crud.posttData(AppLink.removecart, {"usersid" : usersid , "itemsid" : itemsid});
    return response.fold((l)=>l, (r)=>r);
  }
  getCountItems(String usersid , String itemsid) async {
    var response = await crud.posttData(AppLink.cartgetcountitems, {"usersid" : usersid , "itemsid" : itemsid});
    return response.fold((l)=> l, (r) =>r);
  }
  viewcart(String usersid) async {
    var response = await crud.posttData(AppLink.cartview, {"usersid" : usersid});
    return response.fold((l)=> l, (r) =>r);
  }
  checkcoupon(String couponname) async {
    var response = await crud.posttData(AppLink.checkcoupon, {"couponname" : couponname});
    return response.fold((l)=> l, (r) =>r);
  }
}