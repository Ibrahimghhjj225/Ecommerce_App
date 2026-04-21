import 'package:ecomercecourse/controller/cart/cart_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/view/widget/cart/appbarcart.dart';
import 'package:ecomercecourse/view/widget/cart/customitemscardcart.dart';
import 'package:ecomercecourse/view/widget/cart/customtopcardcart.dart';
import 'package:ecomercecourse/view/widget/cart/custonbottomnavigationbarcart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:get/get_instance/src/extension_instance.dart' show Inst;
import 'package:get/state_manager.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    //CartController cartController = Get.put(CartController());
    CartController cartController = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: AppColor.blue,
          size: 20,
        ),
        title: Text("My Cart",style: TextStyle(
          color: AppColor.blue,fontWeight: FontWeight.bold,fontSize: 25),),
        backgroundColor: AppColor.white,
        centerTitle: true,
        elevation: 0,
      ),
     // bottomNavigationBar: BottomNavigationBar(items: items),
     bottomNavigationBar: GetBuilder<CartController>(builder: (controller){
      return BottomVavigationBarCart(
             controllercoupon: controller.controllercoupon!,
             onpressedapply: (){
              controller.checkcoupon();
             },
             price: "${cartController.priceorders}",
             discount: "${controller.discountcoupon}",
             shipping: "10",
             totalprice: "${controller.priceorders - controller.priceorders*controller.discountcoupon!/100}",);
     }),
      body: GetBuilder<CartController>(builder: (controller) =>
      ListView(
        children: [
           // CusomAppbarCart(titleCart: "My Cart",),
            SizedBox(height: 10,),
            CustomTopCardCart(title: "You Have ${cartController.totalcountitems} Items In List",),
            Spacer(),
            Container(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  ...List.generate(cartController.data.length, (index){
                    return ListItemsCart(
                      onAdd: () async{
                       await cartController.addCart(cartController.data[index].itemsId!.toString());
                        cartController.refreshPage();
                      },
                      onRemove: () async{
                        await cartController.removeCart(cartController.data[index].itemsId!.toString());
                         cartController.refreshPage();
                      },
                      imagename: "${cartController.data[index].itemsImage}",
                      title: "${cartController.data[index].itemsName}",
                    subtitle: "${cartController.data[index].itemsPrice} \$",
                    num: "${cartController.data[index].countitems}",);
                  })
                  
                  
                ],
              ),
            )
        ],
      ),
      )
    );
  }
}