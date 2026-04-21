import 'package:ecomercecourse/core/class/statusrequest.dart';
import 'package:ecomercecourse/core/functions/handlingdatacontroller.dart';
import 'package:ecomercecourse/core/services/services.dart';
import 'package:ecomercecourse/data/datasource/remote/favorite/myfavorite_data.dart';
import 'package:ecomercecourse/data/models/homemodel/myfavoritemodel.dart';
import 'package:get/get.dart';


class MyfavoriteControllerImp extends GetxController{
  MyfavoriteData myfavoriteData = MyfavoriteData(Get.find());
  late StatusRequest statusRequest;
  List<MyFavoriteModel> data = [];
  //MyService myService = MyService();
  MyService myService = Get.find();
  getData() async {
    statusRequest = StatusRequest.loading;
    var response = await myfavoriteData.getData(myService.sharedpreferences.getString("id")!);
    print("============================ : $response");
    statusRequest = handlingData(response);
    if(StatusRequest.success == statusRequest){
      if(response['status'] == 'success'){
        List responseData = response['data'];
        data.addAll(responseData.map((e) => MyFavoriteModel.fromJson(e)));
      }else{
        statusRequest = StatusRequest.failure;
      }
    }update();
  }
  deleteFromFavorite(String favoriteid) async {
   // statusRequest = StatusRequest.loading;
    var response = await myfavoriteData.deleteFromFavorite(favoriteid);
    data.removeWhere((element)=> element.favoriteId == favoriteid);
    update();
  }
  @override
  void onInit() {
    getData();
    super.onInit();
  }
}