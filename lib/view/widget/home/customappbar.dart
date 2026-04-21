import 'package:ecomercecourse/core/constant/color.dart';
import 'package:flutter/material.dart';
class CustomAppBar extends StatelessWidget {
  final String titleappbar;
  final void Function()? onPressedicon;
  final void Function()? onPressedsearch;
  final void Function()? onPressediconFavorite;
  final void Function(String)? onChanged;
  final TextEditingController mycontroller;
  
  const CustomAppBar({super.key,
  required this.titleappbar,
  required this.onPressedicon,
  required this.onPressedsearch, 
  required this.onPressediconFavorite,
  required this.onChanged,
  required this.mycontroller
  });

  @override
  Widget build(BuildContext context) {
    return Container(
                // padding: EdgeInsets.symmetric(horizontal: 15),
                margin: EdgeInsets.only(top: 5),
                child: Row(
                  children: [
                    Expanded(child: TextFormField(
                      controller: mycontroller,
                      onChanged: onChanged ,
                      decoration: InputDecoration(label: Container(padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(titleappbar,style: TextStyle(color: AppColor.white),
                      )
                      ),
                        prefixIcon: IconButton(icon: Icon(Icons.search,color: AppColor.white,),
                        onPressed:onPressedsearch ,
                                ),
                        hintText: titleappbar,
                        hintStyle: TextStyle(fontSize: 18,color: AppColor.white),
                        border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: AppColor.blue,
                      ),
                    )),
                    SizedBox(child: Container(width: 7,),),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColor.blue,
                      ),
                      width: 60,
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: IconButton(onPressed: onPressediconFavorite,
                       icon: Icon(Icons.favorite_border_outlined,
                        size: 30,
                        color: AppColor.white,
                      )),
                      ),
                     /* SizedBox(child: Container(width: 10,),),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColor.blue,
                      ),
                      width: 60,
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: IconButton(onPressed: onPressedicon,
                       icon: Icon(Icons.notifications_active_outlined,
                        size: 30,
                        color: AppColor.white,
                      )),
                      ),*/
                  ],
                ),
              );
  }
}