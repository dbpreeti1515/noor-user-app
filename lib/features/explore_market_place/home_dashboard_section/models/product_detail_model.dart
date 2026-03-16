import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/categories_model.dart';

class ProductDetailModel {
  String? sId;
  String? name;
  String? description;
  CategoriesModel? category;
  int? price;
  List<String>? images;
  bool? inStock;
  SellerId? sellerId;

  ProductDetailModel({
    this.sId,
    this.name,
    this.description,
    this.category,
    this.price,
    this.images,
    this.inStock,
    this.sellerId,
  });

  ProductDetailModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    description = json['description'];
    category =
        json['category'] != null
            ? CategoriesModel.fromJson(json['category'])
            : null;
    price = json['price'];
    if (json['images'] != null) {
      images = json['images'].cast<String>();
    }
    inStock = json['inStock'];
    sellerId =
        json['sellerId'] != null ? SellerId.fromJson(json['sellerId']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['description'] = description;
    if (category != null) {
      data['category'] = category!.toJson();
    }
    data['price'] = price;
    data['images'] = images;
    data['inStock'] = inStock;
    if (sellerId != null) {
      data['sellerId'] = sellerId!.toJson();
    }
    return data;
  }
}

class SellerId {
  String? sId;
  String? name;
  String? bussinesname;
  String? sellerimage;

  SellerId({this.sId, this.name, this.bussinesname, this.sellerimage});

  SellerId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    bussinesname = json['bussinesname'];
    sellerimage = json['sellerimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['bussinesname'] = bussinesname;
    data['sellerimage'] = sellerimage;
    return data;
  }
}
