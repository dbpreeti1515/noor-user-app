class OrderType {
  String? sId;
  String? label;
  String? value;

  OrderType({this.sId, this.label, this.value});

  OrderType.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    label = json['label'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['label'] = label;
    data['value'] = value;
    return data;
  }
}






