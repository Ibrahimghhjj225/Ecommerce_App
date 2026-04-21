import 'package:flutter/material.dart';

import 'color.dart';

ThemeData themeEnglish = ThemeData(
  //fontFamily: "PlayfairDisplay",
  appBarTheme: AppBarTheme(
   // fontFamily:"Cario",
   // color: AppColor.grey,
    iconTheme: IconThemeData(
      color: AppColor.blue,
      size: 20
    ),
    centerTitle: true,
    backgroundColor: AppColor.grey,
    titleTextStyle: TextStyle(
    color: AppColor.blue,fontWeight: FontWeight.bold,fontSize: 25)
  ),
    textTheme:const TextTheme(
      //fontFamily "playfairDisplay",
     /* appBarTheme: AppBarTheme(
        color: AppColor.blue,
      ),*/
      //floatingActionButton:FloatingActionButtonThemeData(backgroundColor: AppColor.blue),
        bodyLarge: TextStyle(fontSize: 22,color: AppColor.black,fontWeight: FontWeight.bold,),
        headlineSmall: TextStyle(color: AppColor.black,fontWeight: FontWeight.bold,fontSize: 26),
        headlineLarge: TextStyle(height: 2,color: AppColor.grey,fontSize: 14),
        bodySmall: TextStyle(color: AppColor.grey,fontSize: 14,height: 2,fontWeight: FontWeight.bold)
    ),
    primarySwatch: Colors.blue
);


ThemeData themeArabic =  ThemeData(
  //fontFamily: "Cairo",
    textTheme:const TextTheme(
        bodyLarge: TextStyle(fontSize: 20,color: AppColor.grey),
        headlineSmall: TextStyle(color: AppColor.black),
        headlineLarge: TextStyle(fontWeight: FontWeight.bold,color: AppColor.black,fontSize: 20),
        bodySmall: TextStyle(color: AppColor.grey,fontSize: 13)
    ));