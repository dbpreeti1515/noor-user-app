class BannerModel {
  String? sId;
  String? title;
  BannerImage? image;

  BannerModel({this.sId, this.title, this.image});

  BannerModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    if (json['image'] is String) {
      image = BannerImage(url: json['image']);
    } else if (json['image'] is Map) {
      image = BannerImage.fromJson(json['image'] as Map<String, dynamic>);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['title'] = title;
    if (image != null) {
      data['image'] = image!.toJson();
    }
    return data;
  }
}

class BannerImage {
  String? url;
  String? key;

  BannerImage({this.url, this.key});

  BannerImage.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    key = json['key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = url;
    data['key'] = key;
    return data;
  }
}




