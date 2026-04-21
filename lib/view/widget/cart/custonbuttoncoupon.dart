import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/material.dart';

class CustomButtonCoupon extends StatelessWidget {
  final String textbutton;
  final void Function()? onPressed;
  const CustomButtonCoupon({super.key, required this.textbutton , required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: MaterialButton(
        color: AppColor.blue,
        onPressed: onPressed,
      child: Text(textbutton , style: TextStyle(fontWeight: FontWeight.bold,color: AppColor.white),),
      ),
    );
  }
}