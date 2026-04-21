import 'package:ecomercecourse/controller/cart/checkout_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/constant/image_assets.dart';
import 'package:ecomercecourse/view/widget/checkout/cardaddresscheckout.dart';
import 'package:ecomercecourse/view/widget/checkout/carddeliverytypecheckout.dart';
import 'package:ecomercecourse/view/widget/checkout/cardpaymentmethod.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:get/get_instance/src/extension_instance.dart';

class CheckOut extends StatelessWidget {
  const CheckOut({super.key});

  @override
  Widget build(BuildContext context) {
    CheckoutController controller = Get.put(CheckoutController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Check out"),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: MaterialButton(
        color: AppColor.blue,
        textColor: AppColor.white,
        onPressed: (){
          controller.checkout();
        },child: Text("Checkout",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),),),
      body: GetBuilder<CheckoutController>(builder: (controller)=>
      controller.statusRequest == StatusRequest.loading ? Center(child: Text("Loading..."),) : Container(
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
          Text("Choose Payment Method",style: TextStyle(color: AppColor.blue1,fontWeight: FontWeight.bold,fontSize: 16),),
          SizedBox(height: 10,),
          InkWell(
            onTap: (){
              controller.choosePaymentMethod("0");
            },
            child: CardPaymentMethodCheckout(title:"Cash On Delivery" ,
             isActive: controller.paymentMethod == "0" ? true : false,)),
            InkWell(
              onTap: (){
                controller.choosePaymentMethod("1");
              },
              child: CardPaymentMethodCheckout(title: "Payment Cards",
               isActive:  controller.paymentMethod == "1" ? true :  false,)),
            SizedBox(height: 20,),
            Text("Choose Delivery Type",style: TextStyle(color: AppColor.blue1,fontWeight: FontWeight.bold,fontSize: 16),),
            SizedBox(height: 10,),
            Row(
              children: [
                InkWell(
                  onTap: (){
                    controller.chooseDeliveryType("0");
                  },
                  child: CardDeliveryTypeCheckout(imagename: AppImageAsset.saudiflag,title: "Delivery",
                  isActive:controller.deliveryType == "0" ? true : false,)),
                SizedBox(width: 10,),
                InkWell(
                  onTap: (){
                    controller.chooseDeliveryType("1");
                  },
                  child: CardDeliveryTypeCheckout(imagename: AppImageAsset.ukflag,title: "Drive Thru",
                  isActive: controller.deliveryType == "1" ? true : false)),
              ],
            ),
            SizedBox(height: 20,),
            if(controller.deliveryType == "0")
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Choose Shipping Address",style: TextStyle(color: AppColor.blue1,fontWeight: FontWeight.bold,fontSize: 16),),
            SizedBox(height: 10,),
            ...List.generate(controller.dataAddress.length , (index)=>InkWell(
              onTap: (){
                controller.chooseShippingAddress(controller.dataAddress[index].addressId!.toString());
              },
              child: CardAddressCheckout(
                title: "${controller.dataAddress[index].addressCity}",body: "${controller.dataAddress[index].addressStreet}",
                isActive: controller.addressid == controller.dataAddress[index].addressId ? true : false,),
            ),),
                SizedBox(height: 10,),
            
            ],)
            
          ],
        ),
      )
      )
    );
  }
}