import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class AddressData {
  Crud crud;
  AddressData(this.crud);
  GetData(String usersid) async{
    var response = await crud.posttData(AppLink.addressView, {
      "usersid": usersid
    });
    return response.fold((l)=>l, (r)=>r);
  }
  AddAddress(String usersid , String name , String city , String street , String lat , String long) async{
    var response = await crud.posttData(AppLink.addressAdd, {
      "usersid": usersid,
      "name"   : name,
      "city"   : city,
      "street" : street,
      "lat"    : lat,
      "long"   : long
    });
    return response.fold((l)=>l, (r)=>r);
  }
  EditAddress(String addressid , String name , String city , String street , String lat , String long) async{
    var response = await crud.posttData(AppLink.addressEdit, {
      "usersid": addressid,
      "name"   : name,
      "city"   : city,
      "street" : street,
      "lat"    : lat,
      "long"   : long
    });
    return response.fold((l)=>l, (r)=>r);
  }
  DeleteAddress(String addressid) async{
    var response = await crud.posttData(AppLink.addressDelete, {
      "addressid": addressid
    });
    return response.fold((l)=>l, (r)=>r);
  }
}