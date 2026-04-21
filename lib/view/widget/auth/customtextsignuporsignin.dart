import 'package:flutter/material.dart';
import 'package:ecomercecourse/core/constant/color.dart';
class CustomTextSignUpOrSignIn extends StatelessWidget {
  final String textInk;
  final String text;
  final void Function()? onTap;
  const CustomTextSignUpOrSignIn({super.key,required this.textInk,required this.text,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text,style: TextStyle(color: Colors.black,fontSize: 15),),
        InkWell(
          onTap: onTap,
          child: Text(textInk,style: TextStyle(color: AppColor.blue,fontSize: 20,fontWeight: FontWeight.bold),),)
      ],);
  }
}
