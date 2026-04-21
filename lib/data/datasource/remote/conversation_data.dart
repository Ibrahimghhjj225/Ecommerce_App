import 'package:ecomercecourse/core/class/crud.dart';
import 'package:ecomercecourse/linkapi.dart';

class ConversationData {
  Crud crud;
  ConversationData(this.crud);
  AddConver(String usersid , String title , String message) async {
    var response = await crud.posttData(AppLink.converadd, {
      "usersid": usersid,
      "title": title,
      "message" : message
    });
    return response.fold((l)=>l, (r)=>r);
  }
  EditConver(String conversationid , String title , String message) async {
    var response = await crud.posttData(AppLink.converedit, {
      "usersid": conversationid,
      "title": title,
      "message" : message
    });
    return response.fold((l)=>l, (r)=>r);
  }
  RmoveConver(String Conversationid) async{
    var response = await crud.posttData(AppLink.converremove, {
      "Conversationid": Conversationid
    });
    return response.fold((l)=>l, (r)=>r);
  }

}