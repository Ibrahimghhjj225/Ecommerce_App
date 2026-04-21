import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/data/datasource/remote/test_data.dart';
import 'package:get/get.dart';

class TestController extends GetxController{

  TestData testData = TestData(Get.find()) ;
  List data = [] ;
  late StatusRequest statusrequest ;


  getData () async {
    statusrequest = StatusRequest.loading;
    var response = testData.getData();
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