import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CardAddressCheckout extends StatelessWidget {
  final String title;
  final String body;
  final bool isActive;
  const CardAddressCheckout({super.key, required this.title, required this.body, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Card(
              color:isActive == true ? AppColor.blue : AppColor.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Container(child: ListTile(
                title: Text(title,
                style: TextStyle(color:isActive == true ? AppColor.white : null,fontWeight: FontWeight.bold),),
                subtitle: Text(body,
                style: TextStyle(color:isActive == true ? AppColor.white : null,fontWeight: FontWeight.bold),),),),);
  }
}