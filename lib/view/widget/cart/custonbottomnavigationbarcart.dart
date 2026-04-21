import 'package:ecomercecourse/controller/cart/cart_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart' show AppColor;
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/view/widget/cart/custonbuttonbottom.dart' show CustomBottomButtonCart;
import 'package:ecomercecourse/view/widget/cart/custonbuttoncoupon.dart';
import 'package:flutter/material.dart' show Divider, InputDecoration, OutlineInputBorder, TextFormField;
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class BottomVavigationBarCart extends GetView<CartController> {
  final String price;
  final String discount;
  final String shipping;
  final String totalprice;
  final void Function()? onpressedapply;
  final TextEditingController controllercoupon;
  const BottomVavigationBarCart({super.key, required this.price, required this.discount, required this.totalprice, required this.controllercoupon, this.onpressedapply, required this.shipping});

  @override
  Widget build(BuildContext context) {
    Get.put(CartController());
    return Container(
      child: Column(
        //يظهر اخطاء لأن ال الكولوم يأخذ طول الشاشة كاملا لذلك نضعmin
        mainAxisSize: MainAxisSize.min,

        children: [
          GetBuilder<CartController>(builder: (controller)=>
          controller.couponname == null ?
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(children: [
              Expanded(flex: 2,child: TextFormField(
                controller: controllercoupon,
                decoration: InputDecoration(
                  
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 8 , horizontal: 10),
                  hintText: "Coupon Code",
                  border: OutlineInputBorder(),fillColor: AppColor.blue,
                  
                ),
              )),
              SizedBox(width: 5,),
              Expanded(flex: 1,child: CustomButtonCoupon(textbutton: "Apply", onPressed: onpressedapply),)
            ],),
          ) : Container(child: Text("Coupon ${controller.couponname!}",style: TextStyle(color: AppColor.blue,fontWeight: FontWeight.bold),),)
          ),
          
         Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.blue,width: 2),
            borderRadius: BorderRadius.circular(10)
          ),
          child: Column(
            children: [
               Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("price",style: TextStyle(fontSize: 15),)),
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("$price \$",style: TextStyle(fontSize: 15),))
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("discount",style: TextStyle(fontSize: 15),)),
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("$discount",style: TextStyle(fontSize: 15),))
              
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("shipping",style: TextStyle(fontSize: 15),)),
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("$shipping \$",style: TextStyle(fontSize: 15),))
              
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Divider(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Text("total price",style: TextStyle(fontSize: 15,color: AppColor.green,fontWeight: FontWeight.bold),)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Text("$totalprice \$",style: TextStyle(fontSize: 15,color: AppColor.green,fontWeight: FontWeight.bold),))
            ],
          ),
            ],
          ),
         ),
          SizedBox(height: 10,),
          CustomBottomButtonCart(textbutton: "Order", onPressed: (){
            controller.goToPageCheckout();
          },)
        ],

      ),
     );
  }
}