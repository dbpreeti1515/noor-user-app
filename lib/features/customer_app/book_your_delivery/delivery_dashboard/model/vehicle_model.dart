class VehicleModel {
  String? sId;
  // String? type;
  String? name;
  String? label;
  String? imagePath;
  List<TruckDetails>? truckDetails;

  VehicleModel({
    this.sId,
    // this.type,
    this.name,
    this.label,
    this.imagePath,
    this.truckDetails,
  });

  VehicleModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    // if (json['type'] is List) {
    //   final list = json['type'] as List;
    //   type = list.isNotEmpty ? list.first.toString() : null;
    // } else {
    //   type = json['type']?.toString();
    // }

    name = json['name'];
    label = json['label'];
    imagePath = json['imagePath'];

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
    // data['type'] = type;
    data['name'] = name;
    data['label'] = label;
    data['imagePath'] = imagePath;

    if (truckDetails != null) {
      data['truckDetails'] = truckDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TruckDetails {
  String? sId;
  String? type;
  String? name;
  String? label;
  String? maximumLoad;
  String? size;
  String? imagePath;
  // List<LoadType>? loadType;
  String? truckSizeId;

  TruckDetails({
    this.sId,
    this.type,
    this.name,
    this.label,
    this.maximumLoad,
    this.size,
    this.imagePath,
    // this.loadType,
    this.truckSizeId,
  });

  TruckDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    type = json['type'];
    name = json['name'];
    label = json['label'];
    maximumLoad = json['maximumLoad'];
    size = json['size'];
    imagePath = json['imagePath'];
    // if (json['loadType'] != null) {
    //   loadType = <LoadType>[];
    //   json['loadType'].forEach((v) {
    //     loadType!.add(LoadType.fromJson(v));
    //   });
    // }
    truckSizeId = json['truckSizeId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['type'] = type;
    data['name'] = name;
    data['label'] = label;
    data['maximumLoad'] = maximumLoad;
    data['size'] = size;
    data['imagePath'] = imagePath;
    // if (loadType != null) {
    //   data['loadType'] = loadType!.map((v) => v.toJson()).toList();
    // }
    data['truckSizeId'] = truckSizeId;
    return data;
  }
}

// class LoadType {
//   String? name;
//   String? label;

//   LoadType({this.name, this.label});

//   LoadType.fromJson(Map<String, dynamic> json) {
//     name = json['name'];
//     label = json['label'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['name'] = name;
//     data['label'] = label;
//     return data;
//   }
// }






