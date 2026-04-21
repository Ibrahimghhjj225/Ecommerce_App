import 'package:ecomercecourse/controller/orders/pending_controller.dart';
import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/data/models/orders_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
/*
class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OredrsPendingController());
    return Scaffold(
      appBar: AppBar(
        title: Text("Orders"),
        centerTitle: true,
      ),
      body: Container(
        child: GetBuilder<OredrsPendingController>(builder: (controller)=>
        controller.statusRequest == StatusRequest.loading ? Center(child: Text("Loading..."),) : 
        ListView.builder(
          itemCount: controller.data.length ,
          itemBuilder: (context , index){
           return CardOrderList(listdata: controller.data[index],);
        })
        )
        ),
      );
    
  }
}
class CardOrderList extends GetView<OredrsPendingController> {
  final OrdersModel listdata;
  const CardOrderList({super.key, required this.listdata});

  @override
  Widget build(BuildContext context) {
    return Card(child: Container(
  padding: EdgeInsets.all(10),
  margin: EdgeInsets.only(bottom: 10),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text("orders number : #${listdata.ordersId}",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
    Divider(),
    Text("Order type : ${controller.printTypeOrder(listdata.ordersType.toString())}"),
    Text("Order price : ${listdata.ordersPrice}"),
    Text("Delivery price : ${listdata.ordersPricedelivery}"),
    Text("Payment method : ${controller.printPaymentMethod(listdata.ordersPaymentmethod!.toString())}"),
    Text("Order Status : ${controller.printOrderStatus(listdata.ordersStatus!.toString())}"),
    Divider(),
    Row(
      children: [
        Text("Total Price : ${listdata.ordersTotalprice}",style: TextStyle(color: AppColor.blue,fontWeight: FontWeight.bold),),
        Spacer(),
        MaterialButton(onPressed: (){
          controller.goToOrderDetails();
        },
        color: AppColor.blue1,
        textColor: AppColor.white,
        child: Text("Details",),
        )
      ],

    )
  ],
),),
);
  }
}*/