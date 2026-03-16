class MarketChatListModel {
  String? sId;
  String? status;
  String? productId;
  ChatPartner? chatPartner;
  LastMessage? lastMessage;
  String? updatedAt;

  MarketChatListModel({
    this.sId,
    this.status,
    this.productId,
    this.chatPartner,
    this.lastMessage,
    this.updatedAt,
  });

  MarketChatListModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    status = json['status'];
    productId = json['productId'];
    chatPartner =
        json['chatPartner'] != null
            ? ChatPartner.fromJson(json['chatPartner'])
            : null;
    lastMessage =
        json['lastMessage'] != null
            ? LastMessage.fromJson(json['lastMessage'])
            : null;
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['status'] = status;
    data['productId'] = productId;
    if (chatPartner != null) {
      data['chatPartner'] = chatPartner!.toJson();
    }
    if (lastMessage != null) {
      data['lastMessage'] = lastMessage!.toJson();
    }
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class ChatPartner {
  String? sId;
  String? name;
  String? profilePicture;

  ChatPartner({this.sId, this.name, this.profilePicture});

  ChatPartner.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    profilePicture = json['profilePicture'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['profilePicture'] = profilePicture;
    return data;
  }
}

class LastMessage {
  String? text;
  String? createdAt;
  bool? isRead;
  String? type;

  LastMessage({this.text, this.createdAt, this.isRead, this.type});

  LastMessage.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    createdAt = json['createdAt'];
    isRead = json['isRead'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['text'] = text;
    data['createdAt'] = createdAt;
    data['isRead'] = isRead;
    data['type'] = type;
    return data;
  }
}
