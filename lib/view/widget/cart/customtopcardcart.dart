import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/widgets.dart';

class CustomTopCardCart extends StatelessWidget {
  final String title;
  const CustomTopCardCart({super.key,required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
              padding: EdgeInsets.all(4),
              margin: EdgeInsets.symmetric(horizontal: 20),
              //height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColor.green
              ),
              child: Text(title,textAlign: TextAlign.center,style: TextStyle(color: AppColor.white),),
            );
  }
}