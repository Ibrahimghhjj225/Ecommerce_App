import 'package:ecomercecourse/controller/home/productdetails_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class SubItemsList extends GetView<ProductDetailsControllerImp> {
  const SubItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    //هاها عرفنا فائدة ال getview
    ProductDetailsControllerImp controller = Get.put(ProductDetailsControllerImp());
    return Row(
                children: [
                  ...List.generate(controller.subItems.length,(index){
                    return Container(
                  margin: EdgeInsets.only(right: 10),
                  alignment: Alignment.center,
                  height: 60,
                  width: 90,
                  padding: EdgeInsets.only(bottom: 6),
                  decoration: BoxDecoration(
                    color: controller.subItems[index]['active'] == "0" ? AppColor.blue : AppColor.white,
                    border: Border.all(color: AppColor.blue//,width: 20
                    ),
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Text(controller.subItems[index]['name'],style: TextStyle(
                    color: controller.subItems[index]['active'] == "1" ? AppColor.white : AppColor.black,
                    fontWeight: FontWeight.bold),),
                 ) ;
                  }),
                ],
              );
  }
}