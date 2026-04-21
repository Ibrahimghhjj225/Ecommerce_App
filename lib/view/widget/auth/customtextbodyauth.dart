import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomTextBodyAuth extends StatelessWidget {
  final String text;
  const CustomTextBodyAuth({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text,style: Theme.of(context).textTheme.bodySmall,textAlign: TextAlign.center,);
  }
}