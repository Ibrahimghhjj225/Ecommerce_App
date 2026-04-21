class AppLink{
  static const String  server1 = "http://192.168.245.232/ecommerce";
  static const String  server2 = "http://192.168.57.232/ecommerce";
  static const String  test   = "$server2/test.php";
  static const String notification = "$server1/notification.php";
  // ==============auth==================================
  static const String signup = "$server1/auth/signup.php";
  static const String signin = "$server1/auth/login.php";
  static const String verifycode = "$server1/auth/verifycode.php";
  //===============forgetpassword========================
  static const String checkemail = "$server1/forgetpassword/checkemail.php";
  static const String resetpassword = "$server1/forgetpassword/resetpassword.php";
  static const String verifycodeforgetpassword = "$server2/forgetpassword/verifycode.php";
  //===============images================================
  static const String imagesItems = "$server1/uplode/items";
  static const String imagescategories = "$server1/uplode/categories";
  //===============home==================================
  static const String homepage = "$server1/home.php";
  //===============items=================================
  static const String items = "$server1/items/items.php";
  static const String searchitems = "$server1/items/search.php";
  //================favorite==========================
  static const String favoriteAdd = "$server1/favorite/add.php";
  static const String favoriteRemove = "$server1/favorite/remove.php";
  static const String myfavorite = "$server1/favorite/view.php";
  static const String deletefromfavorite = "$server1/favorite/deletefromfavorite.php";
  //=====================cart=====================
  static const String cartview = "$server1/cart/view.php";
  static const String addcart = "$server1/cart/add.php";
  static const String removecart = "$server1/cart/remove.php";
  static const String cartgetcountitems = "$server1/cart/getcountitems.php";
  //======================address====================
  static const String addressView = "$server1/address/view.php";
  static const String addressAdd = "$server1/address/add.php";
  static const String addressEdit = "$server1/address/edit.php";
  static const String addressDelete = "$server1/address/delete.php";
  //======================coupon==============
  static const String checkcoupon = "$server1/coupon/checkcoupon.php";
  //========================checkout=================
  static const String checkout = "$server1/orders/add.php";
  static const String orderspending = "$server1/orders/orders.php";
  static const String ordersachive = "$server1/orders/archive.php";
  //=============================conversation===============
  static const String converadd = "$server1/conversation/add.php";
  static const String converedit = "$server1/conversation/edit.php";
  static const String converremove = "$server1/conversation/remove.php";
  //================================profile=============
  static const String userprofile = "$server1/profile/userprofile.php";
  //==================
  static const String ossers = "$server1/";
  static const String rating = "$server1/rating.php";

  



}