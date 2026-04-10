class SellerProductModel {
  String? id;
  String? name;
  String? description;
  SellerCategory? category;
  SellerCategory? subCategory; // ✅ FIXED
  double? price;
  List<String>? images;
  bool? inStock;
  String? sellerId;
  String? userId;
  String? createdAt;
  String? updatedAt;

  SellerProductModel({
    this.id,
    this.name,
    this.description,
    this.category,
    this.subCategory,
    this.price,
    this.images,
    this.inStock,
    this.sellerId,
    this.userId,
    this.createdAt,
    this.updatedAt,
  });

  factory SellerProductModel.fromJson(Map<String, dynamic> json) {
    return SellerProductModel(
      id: json['_id'],
      name: json['name'],
      description: json['description'],

      // ✅ Safe parsing
      category:
          json['category'] is Map<String, dynamic>
              ? SellerCategory.fromJson(json['category'])
              : null,

      // ✅ FIXED (object now)
      subCategory:
          json['subCategory'] is Map<String, dynamic>
              ? SellerCategory.fromJson(json['subCategory'])
              : null,

      // ✅ Safe number conversion
      price: (json['price'] as num?)?.toDouble(),

      images: json['images'] != null ? List<String>.from(json['images']) : [],

      inStock: json['inStock'] ?? false,
      sellerId: json['sellerId'],
      userId: json['userId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'category': category?.toJson(),
      'subCategory': subCategory?.toJson(), // ✅ FIXED
      'price': price,
      'images': images,
      'inStock': inStock,
      'sellerId': sellerId,
      'userId': userId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

class SellerCategory {
  String? id;
  String? name;
  SellerCategoryIcon? icon;
  String? parentId;

  SellerCategory({this.id, this.name, this.icon, this.parentId});

  factory SellerCategory.fromJson(Map<String, dynamic> json) {
    return SellerCategory(
      id: json['_id'],
      name: json['name'],
      icon:
          json['icon'] != null
              ? SellerCategoryIcon.fromJson(json['icon'])
              : null,
      parentId: json['parentId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'icon': icon?.toJson(),
      'parentId': parentId,
    };
  }
}

class SellerCategoryIcon {
  String? url;
  String? key;
  String? fileName;
  String? mimeType;
  int? sizeBytes;

  SellerCategoryIcon({
    this.url,
    this.key,
    this.fileName,
    this.mimeType,
    this.sizeBytes,
  });

  factory SellerCategoryIcon.fromJson(Map<String, dynamic> json) {
    return SellerCategoryIcon(
      url: json['url'],
      key: json['key'],
      fileName: json['fileName'],
      mimeType: json['mimeType'],
      sizeBytes: json['sizeBytes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'key': key,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
    };
  }
}

class SellerProductResponse {
  String? status;
  String? message;
  List<SellerProductModel>? data;
  SellerPagination? pagination;

  SellerProductResponse({
    this.status,
    this.message,
    this.data,
    this.pagination,
  });

  factory SellerProductResponse.fromJson(Map<String, dynamic> json) {
    return SellerProductResponse(
      status: json['status'],
      message: json['message'],
      data:
          json['data'] != null
              ? (json['data'] as List)
                  .map((i) => SellerProductModel.fromJson(i))
                  .toList()
              : [],
      pagination:
          json['pagination'] != null
              ? SellerPagination.fromJson(json['pagination'])
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data?.map((e) => e.toJson()).toList(),
      'pagination': pagination?.toJson(),
    };
  }
}

class SellerPagination {
  int? currentPage;
  int? totalPages;
  int? totalCount;
  int? limit;

  SellerPagination({
    this.currentPage,
    this.totalPages,
    this.totalCount,
    this.limit,
  });

  factory SellerPagination.fromJson(Map<String, dynamic> json) {
    return SellerPagination(
      currentPage: json['currentPage'],
      totalPages: json['totalPages'],
      totalCount: json['totalCount'],
      limit: json['limit'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentPage': currentPage,
      'totalPages': totalPages,
      'totalCount': totalCount,
      'limit': limit,
    };
  }
}
