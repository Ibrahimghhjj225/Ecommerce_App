import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/cupertino.dart';

class CustomTitleHome extends StatelessWidget {
  final String title;
  const CustomTitleHome({super.key,required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Text(title,style: TextStyle(
                  color: AppColor.blue,fontWeight: FontWeight.bold,fontSize: 20),),
    );
  }
}