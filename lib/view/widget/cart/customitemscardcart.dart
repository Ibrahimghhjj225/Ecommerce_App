import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomercecourse/core/constant/color.dart';
import 'package:ecomercecourse/linkapi.dart' show AppLink;
import 'package:flutter/material.dart';

class ListItemsCart extends StatelessWidget {
  final String title;
  final String subtitle;
  final String num;
  final String imagename;
  final void Function()? onAdd;
  final void Function()? onRemove;
  const ListItemsCart({super.key,
   required this.title,
   required this.subtitle,
   required this.num,
   required this.imagename,
   required this.onAdd,
   required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Card(
                  child: Container(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child:Container(
                            color: AppColor.blue,
                            child: CachedNetworkImage(
                            imageUrl: "${AppLink.imagesItems}/$imagename",
                            height: 90,fit: BoxFit.cover,),
                          ) ),
                          Expanded(
                            flex: 3,
                            child: ListTile(
                              title: Text(title,style: TextStyle(fontSize: 15),),
                            subtitle: Text(subtitle,style: TextStyle(color: AppColor.blue,fontSize: 17),),)),
                           // ExpandIcon(onPressed: onPressed)
                           Expanded(child: Column(
                            children: [
                              Container(
                                height: 35,
                                child: IconButton(onPressed: onAdd, icon: Icon(Icons.add))),
                              Container(
                                height: 30,
                                child: Text(num,style: TextStyle(fontFamily: "sans"),)),
                              Container(
                                height: 25,
                                child: IconButton(onPressed: onRemove, icon: Icon(Icons.remove)))
                            ],
                           ))
                      ],
                    ),
                  ),
                );
  }
}