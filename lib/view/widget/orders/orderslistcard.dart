
import 'package:ecomercecourse/controller/orders/pending_controller.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/data/models/orders_model.dart';
import 'package:ecomercecourse/view/screen/orders/dialograting.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:jiffy/jiffy.dart';
/*
class CardOrdersList extends GetView<OredrsPendingController> {
  final OrdersModel listdata;
  const CardOrdersList({Key? key, required this.listdata}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text("Order Number : #${listdata.ordersId}",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const Spacer(),
                  // Text(listdata.ordersDatetime!)
                  Text(
                    //Jiffy(listdata.ordersDatetime!, "yyyy-MM-dd").fromNow(),
                    "lll",
                    style: const TextStyle(
                        color: AppColor.blue,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              Divider(),
              Text(
                  "Order Type : ${controller.printOrderType(listdata.ordersType!)}"),
              Text("Order Price : ${listdata.ordersPrice} \$"),
              Text("Delivery Price : ${listdata.ordersPricedelivery} \$ "),
              Text(
                  "Payment Method : ${controller.printPaymentMethod(listdata.ordersPaymentmethod!)} "),
              Text(
                  "Order Status : ${controller.printOrderStatus(listdata.ordersStatus!)} "),
              const Divider(),
              Row(
                children: [
                  Text("Total Price : ${listdata.ordersId} \$ ",
                      style: const TextStyle(
                          color: AppColor.blue,
                          fontWeight: FontWeight.bold)),
                  const Spacer(),
                  MaterialButton(
                    onPressed: () {
                      Get.toNamed(AppRoute.ordersdetails,
                          arguments: {"ordersmodel": listdata});
                    },
                    color: AppColor.blue1,
                    textColor: AppColor.blue,
                    child: const Text("Details"),
                  ),
                  SizedBox(width: 10,),
                  MaterialButton(
                    onPressed: () {
                      showDialogRating(context);
                    },
                    color: AppColor.blue1,
                    textColor: AppColor.blue,
                    child: const Text("Rating"),
                  ),
                  
                  SizedBox(width: 10),
                 if (listdata.ordersStatus! == "0") MaterialButton(
                    onPressed: () {
                      controller.deleteOrder(listdata.ordersId!);
                    },
                    color: AppColor.blue1,
                    textColor: AppColor.blue,
                    child: const Text("Delete"),
                  )
                ],
              ),
            ],
          )),
    );
  }
}
*/
