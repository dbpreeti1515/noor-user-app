import 'dart:io';

class AddProductModel {
  final String? productName;
  final String? description;
  final String? price;
  final String? category;
  final String? categoryId;
  final String? subCategoryId;
  final String? subCategory;
  final List<File>? images;
  final bool? isAvailable;

  AddProductModel({
    this.productName,
    this.description,
    this.price,
    this.category,
    this.categoryId,
    this.subCategoryId,
    this.subCategory,
    this.images,
    this.isAvailable,
  });

  factory AddProductModel.fromJson(Map<String, dynamic> json) =>
      AddProductModel(
        productName: json["product_name"],
        description: json["description"],
        price: json["price"],
        category: json["category"],
        categoryId: json["categoryId"],
        subCategoryId: json["subCategoryId"],
        subCategory: json["subCategory"],
        images:
            json["images"] == null
                ? []
                : List<File>.from(json["images"]!.map((x) => File(x))),
        isAvailable: json["is_available"],
      );

  Map<String, dynamic> toJson() => {
    "product_name": productName,
    "description": description,
    "price": price,
    "category": category,
    "categoryId": categoryId,
    "subCategoryId": subCategoryId,
    "subCategory": subCategory,
    "images":
        images == null ? [] : List<dynamic>.from(images!.map((x) => x.path)),
    "is_available": isAvailable,
  };
}






