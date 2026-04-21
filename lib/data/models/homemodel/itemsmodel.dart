// To parse this JSON data, do
//
// final itemsModel = itemsModelFromJson(jsonString);

import 'dart:convert';

List<ItemsModel> itemsModelFromJson(String str) =>
    List<ItemsModel>.from(json.decode(str).map((x) => ItemsModel.fromJson(x)));

String itemsModelToJson(List<ItemsModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ItemsModel {
  int? itemsId;
  String? itemsName;
  String? itemsNameAr;
  String? itemsDesc;
  String? itemsDescAr;
  String? itemsImage;
  int? itemsCount;
  int? itemsActive;
  int? itemsPrice;
  int? itemsDiscount;
  DateTime? itemsDate;
  int? itemsCat;
  int? favorite;
 // String? itemspricediscount;

  ItemsModel({
    this.itemsId,
    this.itemsName,
    this.itemsNameAr,
    this.itemsDesc,
    this.itemsDescAr,
    this.itemsImage,
    this.itemsCount,
    this.itemsActive,
    this.itemsPrice,
    this.itemsDiscount,
    this.itemsDate,
    this.itemsCat,
    this.favorite,
    //this.itemspricediscount,
  });

  factory ItemsModel.fromJson(Map<String, dynamic> json) => ItemsModel(
        itemsId: json["items_id"] ,
        itemsName: json["items_name"],
        itemsNameAr: json["items_name_ar"],
        itemsDesc: json["items_desc"],
        itemsDescAr: json["items_desc_ar"],
        itemsImage: json["items_image"],
        itemsCount: json["items_count"],
        itemsActive: json["items_active"],
        itemsPrice: json["items_price"],
        itemsDiscount: json["items_discount"],
        itemsDate: json["items_date"] != null
            ? DateTime.tryParse(json["items_date"])
            : null,
        itemsCat: json["items_cat"],
        favorite: json["favorite"] ?? 0,
        //itemspricediscount: json["itemspricediscount"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "items_id": itemsId,
        "items_name": itemsName,
        "items_name_ar": itemsNameAr,
        "items_desc": itemsDesc,
        "items_desc_ar": itemsDescAr,
        "items_image": itemsImage,
        "items_count": itemsCount,
        "items_active": itemsActive,
        "items_price": itemsPrice,
        "items_discount": itemsDiscount,
        "items_date": itemsDate?.toIso8601String(),
        "items_cat": itemsCat,
        "favorite": favorite ?? 0,
       // "itemspricediscount" : itemspricediscount ?? 0
      };
}