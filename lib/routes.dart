import 'package:ecomercecourse/bindings/itemsbinding.dart';
import 'package:ecomercecourse/controller/home/items_controller.dart';
import 'package:ecomercecourse/core/middleware/mymiddleware.dart';
import 'package:ecomercecourse/view/address/add.dart';
import 'package:ecomercecourse/view/address/addpart2.dart';
import 'package:ecomercecourse/view/address/edit.dart';
import 'package:ecomercecourse/view/address/view.dart';
import 'package:ecomercecourse/view/openmaps.dart';
import 'package:ecomercecourse/view/screen/conversation.dart';
import 'package:ecomercecourse/view/screen/language.dart';
import 'package:ecomercecourse/view/screen/orders/archive.dart';
import 'package:ecomercecourse/view/screen/cart.dart';
import 'package:ecomercecourse/view/screen/checkout.dart';
import 'package:ecomercecourse/view/screen/favorite.dart';
import 'package:ecomercecourse/view/screen/homescreen.dart';
import 'package:ecomercecourse/view/screen/items.dart';
import 'package:ecomercecourse/view/screen/orders/orderdetails.dart';
import 'package:ecomercecourse/view/screen/orders/pending.dart';
import 'package:ecomercecourse/view/screen/productdetails.dart';
import 'package:flutter/cupertino.dart';
import 'package:ecomercecourse/view/screen/auth/checkemail.dart';
import 'package:ecomercecourse/view/screen/auth/forgetpassword/forgetpassword.dart';
import 'package:ecomercecourse/view/screen/auth/login.dart';
import 'package:ecomercecourse/core/constant/routes.dart';
import 'package:ecomercecourse/view/screen/auth/forgetpassword/resetpassword.dart';
import 'package:ecomercecourse/view/screen/auth/signup.dart';
import 'package:ecomercecourse/view/screen/auth/forgetpassword/success_resetpassword.dart';
import 'package:ecomercecourse/view/screen/auth/forgetpassword/verifycode.dart';
import 'package:ecomercecourse/view/screen/auth/verifycodesignup.dart';
import 'package:ecomercecourse/view/screen/onboarding.dart';
import 'package:ecomercecourse/view/screen/auth/successsignup.dart';
import 'package:ecomercecourse/view/screen/validinternet.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:path/path.dart';
/*
ItemsControllerImp controller = Get.put(ItemsControllerImp());
Map <String,Widget Function(BuildContext)> routes = {
  AppRoute.login           : (context) => const Login(),
  AppRoute.onboarding      : (context) => const Onboarding(),
  AppRoute.signup          : (context) => const Signup(),
  AppRoute.forgetPassword  : (context) => const ForgetPassword(),
  AppRoute.resetpassword   : (context) => const ResetPassword(),
  AppRoute.verifycode      : (context) => const VerifyCode(),
  AppRoute.successsignup   : (context) => const SuccessSignUp(),
  AppRoute.checkemail      : (context) => const CheckEmail(),
  AppRoute.verifycodesignup: (context) => const VerifyCodeSihnUp(),
  AppRoute.validinternet   : (context) => const ValidInternet(),
  //
  AppRoute.homepage        : (context) => const HomeScreen(),
  AppRoute.items           : (context) => const Products(),
  AppRoute.productdetails  : (context) => ProductDetails(),


  AppRoute.successresetpassword: (context) => const SuccessResetpassword(),
  AppRoute.myfavorite : (context) => const MyFavorite(),
  AppRoute.cart : (context) => Cart(),

  AppRoute.addressview : (context) => AddressView(),
  AppRoute.addressadd : (context) => AddressAdd(),
  AppRoute.addressedit : (context) => AddressEdit(),
  AppRoute.addressaddpart2 : (context) => AddAddressPart2(),
  AppRoute.checkout : (context)=> CheckOut(),
  AppRoute.orders : (context)=> Orders(),
  AppRoute.archive : (context)=> Archive(),
  AppRoute.orderdetails : (context) => Orderdetails(),
  //==========
  AppRoute.googlemaps : (context)=> MapScreen(), 
  AppRoute.conversation: (context)=> Conversation(), 
  };*/

  List<GetPage<dynamic>> getPages = [
GetPage(name: "/", page: ()=> Language() , middlewares: [
  MyMiddleware()
]),
  // 🔐 Auth
  GetPage(name: AppRoute.login, page: () => const Login()),
  GetPage(name: AppRoute.onboarding, page: () => const Onboarding()),
  GetPage(name: AppRoute.signup, page: () => const Signup()),
  GetPage(name: AppRoute.forgetPassword, page: () => const ForgetPassword()),
  GetPage(name: AppRoute.resetpassword, page: () => const ResetPassword()),
  GetPage(name: AppRoute.verifycode, page: () => const VerifyCode()),
  GetPage(name: AppRoute.successsignup, page: () => const SuccessSignUp()),
  GetPage(name: AppRoute.checkemail, page: () => const CheckEmail()),
  GetPage(name: AppRoute.verifycodesignup, page: () => const VerifyCodeSihnUp()),
  GetPage(name: AppRoute.validinternet, page: () => const ValidInternet()),

  // 🏠 Home
  GetPage(
    name: AppRoute.homepage,
    page: () => const HomeScreen(),
   // binding: HomeBinding(), // اختياري
  ),

  // 🛒 Items (🔥 أهم واحدة)
  GetPage(
    name: AppRoute.items,
    page: () => const Products(),
    binding: ItemsBinding(),
  ),

  // 📦 Product Details
  GetPage(
    name: AppRoute.productdetails,
    page: () => ProductDetails(),
  ),

  // ❤️ Favorite
  GetPage(
    name: AppRoute.myfavorite,
    page: () => const MyFavorite(),
  ),

  // 🛒 Cart
  GetPage(
    name: AppRoute.cart,
    page: () => Cart(),
    binding: ItemsBinding(),
  ),

  // 📍 Address
  GetPage(name: AppRoute.addressview, page: () => AddressView()),
  GetPage(name: AppRoute.addressadd, page: () => AddressAdd()),
  GetPage(name: AppRoute.addressedit, page: () => AddressEdit()),
  GetPage(name: AppRoute.addressaddpart2, page: () => AddAddressPart2()),

  // 💳 Checkout
  GetPage(name: AppRoute.checkout, page: () => CheckOut()),

  // 📦 Orders
 // GetPage(name: AppRoute.pending, page: () => Orders()),
  GetPage(name: AppRoute.archive, page: () => Archive()),
  GetPage(name: AppRoute.orderdetails, page: () => Orderdetails()),

  // 🗺 Maps
  GetPage(name: AppRoute.googlemaps, page: () => MapScreen()),

  // 💬 Chat
  GetPage(name: AppRoute.conversation, page: () => Conversation()),

];