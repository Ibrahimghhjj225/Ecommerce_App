import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/material.dart';

class MaterialButtonHome extends StatelessWidget {
  final void Function()? onPressed;
  final IconData?  icon;
  final String text;
  final Color? color;
  final bool active;
   MaterialButtonHome({super.key,required this.onPressed,required this.text,required this.icon,required this.active, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(height: 100,
      child: MaterialButton(onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,color:active == true ?AppColor.green : AppColor.grey ,),
          Text(text,style: TextStyle(color:active == true ?AppColor.blue: AppColor.grey ,height: 1.1,fontSize: 8),)
        ],
      ),
      ),
    );
  }
}