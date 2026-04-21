import 'package:flutter/material.dart';
import 'package:ecomercecourse/core/constant/color.dart';

class CustomButtonAuth extends StatelessWidget {
  final String text;
  final void Function()? onpressed;
  const CustomButtonAuth({super.key,required this.text,required this.onpressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 20),
      child: MaterialButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color:  AppColor.blue,
        elevation: 2.0,
        onPressed: onpressed,child:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 100,vertical: 10),
        child: Text(text,style: TextStyle(color: AppColor.white,),textAlign: TextAlign.center,),
      ) ,),
    );
  }
}