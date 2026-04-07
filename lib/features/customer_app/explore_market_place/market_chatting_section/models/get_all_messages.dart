class BuyProduct {
  List<GetAllMessages>? messages;

  BuyProduct({this.messages});

  BuyProduct.fromJson(Map<String, dynamic> json) {
    if (json['messages'] != null) {
      messages = <GetAllMessages>[];
      json['messages'].forEach((v) {
        messages!.add(GetAllMessages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (messages != null) {
      data['messages'] = messages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GetAllMessages {
  String? sId;
  String? conversationId;
  String? type;
  ProductDetails? productDetails;
  String? createdAt;
  Sender? sender;
  String? content;

  GetAllMessages({
    this.sId,
    this.conversationId,
    this.type,
    this.productDetails,
    this.content,
    this.createdAt,
    this.sender,
  });

  GetAllMessages.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    conversationId = json['conversationId'];
    type = json['type'];
    productDetails =
        json['productDetails'] != null &&
                json['productDetails'] is Map &&
                (json['productDetails'] as Map).isNotEmpty
            ? ProductDetails.fromJson(json['productDetails'])
            : null;
    content = json['content'] ?? json['text'];
    createdAt = json['createdAt'];
    sender = json['sender'] != null ? Sender.fromJson(json['sender']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['conversationId'] = conversationId;
    data['type'] = type;
    if (productDetails != null) {
      data['productDetails'] = productDetails!.toJson();
    }
    data['content'] = content;
    data['createdAt'] = createdAt;
    if (sender != null) {
      data['sender'] = sender!.toJson();
    }
    return data;
  }
}

class ProductDetails {
  String? productId;
  String? productName;
  String? productImage;
  int? productPrice;

  ProductDetails({
    this.productId,
    this.productName,
    this.productImage,
    this.productPrice,
  });

  ProductDetails.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    productName = json['productName'];
    productImage = json['productImage'];
    productPrice = json['productPrice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productId'] = productId;
    data['productName'] = productName;
    data['productImage'] = productImage;
    data['productPrice'] = productPrice;
    return data;
  }
}

class Sender {
  String? sId;
  String? name;
  String? role;
  String? profilePicture;

  Sender({this.sId, this.name, this.role, this.profilePicture});

  Sender.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    role = json['role'];
    profilePicture = json['profilePicture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['role'] = role;
    data['profilePicture'] = profilePicture;
    return data;
  }
}






