class DeliveryDetailItemData {
  final String title;
  final String address;
  final String iconPath;
  final bool isPickUp;

  // Pick Up Fields
  final String? senderName;
  final String? phoneNumber;
  final String? pickupDate;
  final String? pickupTime;

  // Drop Off Fields
  final String? receiverName;
  final String? receiverNumber;
  final String? orderType;
  final String? approximateWeight;
  final String? dimensions;
  final String? description;
  final bool initiallyExpanded;

  DeliveryDetailItemData({
    required this.title,
    required this.address,
    required this.iconPath,
    required this.isPickUp,
    this.senderName,
    this.phoneNumber,
    this.pickupDate,
    this.pickupTime,
    this.receiverName,
    this.receiverNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.description,
    this.initiallyExpanded = false,
  });
}
