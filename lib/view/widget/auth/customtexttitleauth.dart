import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomTextTitleAuth extends StatelessWidget {
  final String text;
  final Color? color;
  CustomTextTitleAuth({super.key,required this.text,this.color});

  @override
  Widget build(BuildContext context) {
    return Text(text,style: Theme.of(context).textTheme.headlineLarge!.copyWith(color:color ),) ;
  }
}