import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/address_data.dart';
import 'package:ecomercecourse/data/models/homemodel/address_model.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';

class AddressViewController extends GetxController{
  StatusRequest statusRequest = StatusRequest.none;
  MyService myService = Get.find();
  List<AddressModel> data = [];
  AddressData addressData = AddressData(Get.find());
  deleteAddress(String addressid){
    addressData.DeleteAddress(addressid);
    //data.removeWhere((element) => element.addressId == addressid);
    update();
  }
  getDataAddress() async {
  statusRequest = StatusRequest.loading;
  update();
  var response = await addressData.GetData(myService.sharedpreferences.getString("id")!);
  print("========================Controller $response");
  statusRequest = handlingData(response);
  if(StatusRequest.success == statusRequest){
    if(response['status'] == "success"){
      List listdata = response['data'];
     // data.addAll(listdata.map((e)=>AddressData.fromJson(e)));
      if(data.isEmpty){
        statusRequest = StatusRequest.failure;
      }
    }else{
      statusRequest = StatusRequest.failure;
    }
  }
  update();
  }
  @override
  void onInit() {
    getDataAddress();
    super.onInit();
  }
}