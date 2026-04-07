class CategoriesModel {
  String? sId;
  String? name;
  String? icon;
  // String? parentId;

  CategoriesModel({this.sId, this.name, this.icon});

  CategoriesModel.fromJson(Map<String, dynamic> json) {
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






