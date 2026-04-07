class BookingDetailModel {
  final String? id;
  final String? tripId;
  final String? status;
  final PickupDetail? pickup;
  final List<DropOffDetail>? dropOffs;

  BookingDetailModel({
    this.id,
    this.tripId,
    this.status,
    this.pickup,
    this.dropOffs,
  });

  factory BookingDetailModel.fromJson(Map<String, dynamic> json) {
    var dropOffsList =
        (json['dropOffs'] as List?)
            ?.map((i) => DropOffDetail.fromJson(i))
            .toList();

    return BookingDetailModel(
      id: json['_id']?.toString() ?? json['id']?.toString(),
      tripId: json['tripId']?.toString() ?? json['trip_id']?.toString(),
      status: json['status']?.toString(),
      pickup:
          json['pickup'] != null ? PickupDetail.fromJson(json['pickup']) : null,
      dropOffs: dropOffsList,
    );
  }
}

class PickupDetail {
  final String? address;
  final String? senderName;
  final String? senderPhone;
  final String? pickupDate;
  final String? pickupTime;

  PickupDetail({
    this.address,
    this.senderName,
    this.senderPhone,
    this.pickupDate,
    this.pickupTime,
  });

  factory PickupDetail.fromJson(Map<String, dynamic> json) {
    return PickupDetail(
      address: json['address']?.toString() ?? json['fullAddress']?.toString(),
      senderName: json['senderName']?.toString() ?? json['name']?.toString(),
      senderPhone: json['senderPhone']?.toString() ?? json['phone']?.toString(),
      pickupDate: json['pickupDate']?.toString() ?? json['date']?.toString(),
      pickupTime: json['pickupTime']?.toString() ?? json['time']?.toString(),
    );
  }
}

class DropOffDetail {
  final String? address;
  final String? receiverName;
  final String? receiverPhone;
  final String? orderType;
  final String? weight;
  final String? dimensions;
  final String? description;

  DropOffDetail({
    this.address,
    this.receiverName,
    this.receiverPhone,
    this.orderType,
    this.weight,
    this.dimensions,
    this.description,
  });

  factory DropOffDetail.fromJson(Map<String, dynamic> json) {
    return DropOffDetail(
      address: json['address']?.toString() ?? json['fullAddress']?.toString(),
      receiverName:
          json['receiverName']?.toString() ??
          json['name']?.toString() ??
          json['reviverName']?.toString(),
      receiverPhone:
          json['receiverPhone']?.toString() ??
          json['phone']?.toString() ??
          json['reviverNumber']?.toString(),
      orderType: json['orderType']?.toString(),
      weight:
          json['weight']?.toString() ?? json['approximateWeight']?.toString(),
      dimensions: json['dimensions']?.toString(),
      description: json['description']?.toString(),
    );
  }
}

