import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("67".tr),centerTitle: true,
      ),
      body:ListView(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: AppColor.blue,
            child: Center(
              child: CircleAvatar(

              ),
            ),
          ),
          Card(
            child: Column(
              children: [
                Text(""),
                Text(""),
                
              ],
            ),
          )
        ],
      ),
    );
  }
}