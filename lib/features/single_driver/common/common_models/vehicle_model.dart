class VehicleModel {
  String? sId;
  String? name;
  List<TruckDetails>? truckDetails;

  VehicleModel({this.sId, this.name, this.truckDetails});

  VehicleModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    if (json['truckDetails'] != null) {
      truckDetails =
          (json['truckDetails'] as List)
              .map((v) => TruckDetails.fromJson(v))
              .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    if (truckDetails != null) {
      data['truckDetails'] = truckDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TruckDetails {
  String? sId;
  String? name;
  String? maximumLoad;

  TruckDetails({this.sId, this.name, this.maximumLoad});

  TruckDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    maximumLoad = json['maximumLoad'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['maximumLoad'] = maximumLoad;
    return data;
  }
}









