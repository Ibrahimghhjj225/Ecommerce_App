import 'package:ecomercecourse/core/constant/color.dart' show AppColor;
import 'package:ecomercecourse/core/constant/image_assets.dart' show AppImageAsset;
import 'package:flutter/cupertino.dart';

class CardDeliveryTypeCheckout extends StatelessWidget {
  final String title;
  final String imagename;
  final bool isActive;
  const CardDeliveryTypeCheckout({super.key, required this.title, required this.imagename, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
                  height: 100,
                  width: 120,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor.blue1),
                    color: isActive == true ? AppColor.blue1 : null
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(imagename,width: 60,color: isActive == true ? AppColor.white : null,),
                      Text(title,style: TextStyle(color:isActive == true ? AppColor.white : AppColor.blue,fontWeight: isActive == true ? FontWeight.bold : null),)
                    ],
                  ),
                );
  }
}