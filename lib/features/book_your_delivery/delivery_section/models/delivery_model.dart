class DelivertyStatusModel {
  String? status;
  List<DelivertyStatusData>? data;
  Pagination? pagination;
  String? message;

  DelivertyStatusModel({this.status, this.data, this.pagination, this.message});

  DelivertyStatusModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <DelivertyStatusData>[];
      json['data'].forEach((v) {
        data!.add(DelivertyStatusData.fromJson(v));
      });
    }
    pagination =
        json['pagination'] != null
            ? Pagination.fromJson(json['pagination'])
            : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class DelivertyStatusData {
  String? sId;
  String? status;
  PickupLocation? pickupLocation;
  String? tripuuid;
  List<DeliveryLocation>? deliveryLocation;

  DelivertyStatusData({
    this.sId,
    this.status,
    this.pickupLocation,
    this.tripuuid,
    this.deliveryLocation,
  });

  DelivertyStatusData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    status = json['status'];
    pickupLocation =
        json['pickupLocation'] != null
            ? PickupLocation.fromJson(json['pickupLocation'])
            : null;
    tripuuid = json['tripuuid'];
    if (json['deliveryLocation'] != null) {
      deliveryLocation = <DeliveryLocation>[];
      json['deliveryLocation'].forEach((v) {
        deliveryLocation!.add(DeliveryLocation.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['status'] = status;
    if (pickupLocation != null) {
      data['pickupLocation'] = pickupLocation!.toJson();
    }
    data['tripuuid'] = tripuuid;
    if (deliveryLocation != null) {
      data['deliveryLocation'] =
          deliveryLocation!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PickupLocation {
  String? location;
  String? name;
  String? phoneNumber;
  String? date;
  String? time;
  String? status;

  PickupLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.date,
    this.time,
    this.status,
  });

  PickupLocation.fromJson(Map<String, dynamic> json) {
    location = json['location'];
    name = json['name'];
    phoneNumber = json['phoneNumber'];
    date = json['date'];
    time = json['time'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['location'] = location;
    data['name'] = name;
    data['phoneNumber'] = phoneNumber;
    data['date'] = date;
    data['time'] = time;
    data['status'] = status;
    return data;
  }
}

class DeliveryLocation {
  String? location;
  String? name;
  String? phoneNumber;
  String? status;
  String? productDescription;

  DeliveryLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.status,
    this.productDescription,
  });

  DeliveryLocation.fromJson(Map<String, dynamic> json) {
    location = json['location'];
    name = json['name'];
    phoneNumber = json['phoneNumber'];
    status = json['status'];
    productDescription = json['productDescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['location'] = location;
    data['name'] = name;
    data['phoneNumber'] = phoneNumber;
    data['status'] = status;
    data['productDescription'] = productDescription;
    return data;
  }
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalItems;
  int? itemsPerPage;

  Pagination({
    this.currentPage,
    this.totalPages,
    this.totalItems,
    this.itemsPerPage,
  });

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalItems = json['totalItems'];
    itemsPerPage = json['itemsPerPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    data['totalItems'] = totalItems;
    data['itemsPerPage'] = itemsPerPage;
    return data;
  }
}
