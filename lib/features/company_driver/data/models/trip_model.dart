class TripModel {
  final String? id;
  final String? tripId;
  final String? customerName;
  final String? customerPhone;
  final String? customerImage;
  final String? pickupAddress;
  final String? status;
  final String? scheduledDate;
  final String? scheduledTime;

  TripModel({
    this.id,
    this.tripId,
    this.customerName,
    this.customerPhone,
    this.customerImage,
    this.pickupAddress,
    this.status,
    this.scheduledDate,
    this.scheduledTime,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) {
    // Support nested customer/user object or flat structure
    final customer = json['customer'] ?? json['user'] ?? {};
    final pickup = json['pickup'] ?? json['pickupLocation'] ?? {};

    return TripModel(
      id: json['_id']?.toString() ?? json['id']?.toString(),
      tripId:
          json['tripId']?.toString() ??
          json['trip_id']?.toString() ??
          json['_id']?.toString() ??
          json['id']?.toString(),
      customerName:
          customer['name']?.toString() ??
          customer['fullName']?.toString() ??
          json['customerName']?.toString() ??
          json['name']?.toString(),
      customerPhone:
          customer['phone']?.toString() ??
          customer['phoneNumber']?.toString() ??
          json['customerPhone']?.toString() ??
          json['phone']?.toString(),
      customerImage:
          customer['image']?.toString() ??
          customer['profileImage']?.toString() ??
          json['customerImage']?.toString() ??
          json['image']?.toString(),
      pickupAddress:
          pickup['address']?.toString() ??
          pickup['fullAddress']?.toString() ??
          json['pickupAddress']?.toString() ??
          json['address']?.toString(),
      status: json['status']?.toString(),
      scheduledDate:
          json['scheduledDate']?.toString() ?? json['date']?.toString(),
      scheduledTime:
          json['scheduledTime']?.toString() ?? json['time']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tripId': tripId,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'customerImage': customerImage,
      'pickupAddress': pickupAddress,
      'status': status,
      'scheduledDate': scheduledDate,
      'scheduledTime': scheduledTime,
    };
  }

  @override
  String toString() {
    return 'TripModel(id: $id, tripId: $tripId, customerName: $customerName)';
  }
}

