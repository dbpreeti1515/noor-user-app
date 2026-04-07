class MarketCategoryGroupModel {
  String? id;
  String? name;
  String? icon;
  // String? parentId;
  List<SubCategories>? subCategories;

  MarketCategoryGroupModel({
    this.id,
    this.name,
    this.icon,
    // this.parentId,
    this.subCategories,
  });

  MarketCategoryGroupModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    icon = json['icon'];
    // parentId = json['parentId'];
    if (json['subCategories'] != null) {
      subCategories = <SubCategories>[];
      json['subCategories'].forEach((v) {
        subCategories!.add(SubCategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['icon'] = icon;
    // data['parentId'] = parentId;
    if (subCategories != null) {
      data['subCategories'] = subCategories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubCategories {
  String? sId;
  String? name;
  String? icon;
  // String? parentId;

  SubCategories({this.sId, this.name, this.icon});

  SubCategories.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    icon = json['icon'];
    // parentId = json['parentId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['icon'] = icon;
    // data['parentId'] = parentId;
    return data;
  }
}






