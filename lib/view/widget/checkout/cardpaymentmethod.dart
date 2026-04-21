import 'package:ecomercecourse/core/constant/color.dart' show AppColor;
import 'package:flutter/cupertino.dart';

class CardPaymentMethodCheckout extends StatelessWidget {
  final String title;
  final bool isActive;
  const CardPaymentMethodCheckout({super.key, required this.title, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
            decoration: BoxDecoration(color: isActive == true ? AppColor.blue1 : AppColor.orange,borderRadius: BorderRadius.circular(20)),
            child: Text(title,style: TextStyle(height: 1,color: isActive == true ? AppColor.black : AppColor.white,fontWeight: FontWeight.bold),));
  }
}