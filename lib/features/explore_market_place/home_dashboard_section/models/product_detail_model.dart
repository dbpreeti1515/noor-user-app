class ProductDetailModel {
  String? sId;
  String? name;
  String? description;
  Category? category;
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
        json['category'] != null ? Category.fromJson(json['category']) : null;
    price = json['price'];
    images = json['images'].cast<String>();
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

class Category {
  String? sId;
  String? name;
  String? icon;

  Category({this.sId, this.name, this.icon});

  Category.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    icon = json['icon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['icon'] = icon;
    return data;
  }
}

class SellerId {
  String? sId;
  String? profilePicture;

  SellerId({this.sId, this.profilePicture});

  SellerId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    profilePicture = json['profilePicture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['profilePicture'] = profilePicture;
    return data;
  }
}
