class GetProductList {
  String? status;
  String? message;
  List<GetProductListModel>? data;
  Pagination? pagination;

  GetProductList({this.status, this.message, this.data, this.pagination});

  GetProductList.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <GetProductListModel>[];
      json['data'].forEach((v) {
        data!.add(GetProductListModel.fromJson(v));
      });
    }
    pagination =
        json['pagination'] != null
            ? Pagination.fromJson(json['pagination'])
            : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class GetProductListModel {
  String? sId;
  String? name;
  String? description;
  Category? category;
  int? price;
  List<String>? images;
  bool? inStock;
  Category? subCategory;

  GetProductListModel({
    this.sId,
    this.name,
    this.description,
    this.category,
    this.price,
    this.images,
    this.inStock,
    this.subCategory,
  });

  GetProductListModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    description = json['description'];
    category =
        (json['category'] != null && json['category'] is Map<String, dynamic>)
            ? Category.fromJson(json['category'])
            : null;
    price = json['price'];
    if (json['images'] != null) {
      images = json['images'].cast<String>();
    }
    inStock = json['inStock'];
    subCategory =
        (json['subCategory'] != null &&
                json['subCategory'] is Map<String, dynamic>)
            ? Category.fromJson(json['subCategory'])
            : null;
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
    if (subCategory != null) {
      data['subCategory'] = subCategory!.toJson();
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

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalCount;
  int? limit;

  Pagination({this.currentPage, this.totalPages, this.totalCount, this.limit});

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalCount = json['totalCount'];
    limit = json['limit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    data['totalCount'] = totalCount;
    data['limit'] = limit;
    return data;
  }
}




