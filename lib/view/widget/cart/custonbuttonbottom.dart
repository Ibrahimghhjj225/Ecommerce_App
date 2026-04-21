import 'package:ecomercecourse/core/constant/color.dart' show AppColor;
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomBottomButtonCart extends StatelessWidget {
  final String textbutton;
  final void Function()? onPressed;
  const CustomBottomButtonCart( {super.key, required this.textbutton, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(padding: EdgeInsets.symmetric(horizontal: 20),
    
    child: MaterialButton(
      color: AppColor.blue,
      onPressed: onPressed,
    child: Text(textbutton, style: TextStyle(fontWeight: FontWeight.bold,color: AppColor.white),),
    ),
    );
  }
}