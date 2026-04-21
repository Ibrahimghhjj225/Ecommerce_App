// To parse this JSON data, do
//
// final categoriesModel = categoriesModelFromJson(jsonString);

import 'dart:convert';

List<CategoriesModel> categoriesModelFromJson(String str) =>
    List<CategoriesModel>.from(
        json.decode(str).map((x) => CategoriesModel.fromJson(x)));

String categoriesModelToJson(List<CategoriesModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CategoriesModel {
  int? categoriesId;
  String? categoriesName;
  String? categoriesNameAr;
  String? categoriesImage;
  DateTime? categoriesDatetime;

  CategoriesModel({
    this.categoriesId,
    this.categoriesName,
    this.categoriesNameAr,
    this.categoriesImage,
    this.categoriesDatetime,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) =>
      CategoriesModel(
        categoriesId: json["categories_id"] ,
        categoriesName: json["categories_name"],
        categoriesNameAr: json["categories_name_ar"],
        categoriesImage: json["categories_image"],
        categoriesDatetime: json["categories_datetime"] != null
            ? DateTime.tryParse(json["categories_datetime"])
            : null,
      );

  Map<String, dynamic> toJson() => {
        "categories_id": categoriesId,
        "categories_name": categoriesName,
        "categories_name_ar": categoriesNameAr,
        "categories_image": categoriesImage,
        "categories_datetime":
            categoriesDatetime?.toIso8601String(),
      };
}