class GetProductDetail {
  String? status;
  ProductDetailModel? data;
  String? message;

  GetProductDetail({this.status, this.data, this.message});

  GetProductDetail.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data =
        json['data'] != null ? ProductDetailModel.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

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

class Category {
  String? sId;
  String? name;
  CategoryIcon? icon;

  Category({this.sId, this.name, this.icon});

  Category.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    icon = json['icon'] != null ? CategoryIcon.fromJson(json['icon']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    if (icon != null) {
      data['icon'] = icon!.toJson();
    }
    return data;
  }
}

class CategoryIcon {
  String? url;
  String? key;
  String? fileName;
  String? mimeType;
  int? sizeBytes;

  CategoryIcon({
    this.url,
    this.key,
    this.fileName,
    this.mimeType,
    this.sizeBytes,
  });

  CategoryIcon.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    key = json['key'];
    fileName = json['fileName'];
    mimeType = json['mimeType'];
    sizeBytes = json['sizeBytes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = url;
    data['key'] = key;
    data['fileName'] = fileName;
    data['mimeType'] = mimeType;
    data['sizeBytes'] = sizeBytes;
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






