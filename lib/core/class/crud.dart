import 'dart:convert';

import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:dartz/dartz.dart';
import 'package:ecomercecourse/core/functions/checkinternet.dart';
import 'package:http/http.dart' as http;

class Crud {
  Future<Either<StatusRequest , Map>> posttData(String linkUrl , Map data) async{
    try{

      if(await checkInternet()){
        var response = await http.post(Uri.parse(linkUrl) , body : data);
        if(response.statusCode == 200 || response.statusCode ==201){
          Map responseBody = jsonDecode(response.body);
          // print(responseBody);
          print("ppp");
          return Right(responseBody);
        }else{
          return const Left(StatusRequest.serverfailure);
        }
      }else{
        return const Left(StatusRequest.offlinefailure);
      }

    }catch(e){
      print(e);
      return const Left(StatusRequest.serverexception);
    }

  }
}