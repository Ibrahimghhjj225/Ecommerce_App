import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/notification_data.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController{
  
  NotificationData testData = NotificationData(Get.find()) ;
  List data = [] ;
  late StatusRequest statusrequest ;
  MyService myService = Get.find();

  getData () async {
    statusrequest = StatusRequest.loading;
    var response = testData.getData(myService.sharedpreferences.getString("id")!);
    print("=========================== Controller $response");
    statusrequest = handlingData(response);
    if (StatusRequest.success == statusrequest){
      data.addAll(response['data']);
    }else{
      statusrequest = StatusRequest.failure;
    }
    update();
  }
  @override
  void onInit() {
    // TODO: implement onInit
    getData();
    super.onInit();
  }

}