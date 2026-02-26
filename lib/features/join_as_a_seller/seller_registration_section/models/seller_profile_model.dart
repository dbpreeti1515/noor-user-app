class SellerProfileModel {
  String? sellerId;
  String? businessLogo;
  String? businessEmail;
  String? businessShopName;
  String? businessType;
  String? vatRegistrationNumber;
  String? city;
  String? street;
  String? postalCode;
  String? businessPhoneNumber;
  String? nationalId;
  String? taxIdentificationNumber;
  List<String>? nationalIdImage;

  SellerProfileModel({
    this.sellerId,
    this.businessLogo,
    this.businessEmail,
    this.businessShopName,
    this.businessType,
    this.vatRegistrationNumber,
    this.city,
    this.street,
    this.postalCode,
    this.businessPhoneNumber,
    this.nationalId,
    this.taxIdentificationNumber,
    this.nationalIdImage,
  });

  SellerProfileModel.fromJson(Map<String, dynamic> json) {
    sellerId = json['sellerId'];
    businessLogo = json['businessLogo'];
    businessEmail = json['businessEmail'];
    businessShopName = json['businessShopName'];
    businessType = json['businessType'];
    vatRegistrationNumber = json['vatRegistrationNumber'];
    city = json['city'];
    street = json['street'];
    postalCode = json['postalCode'];
    businessPhoneNumber = json['businessPhoneNumber'];
    nationalId = json['nationalId'];
    taxIdentificationNumber = json['taxIdentificationNumber'];
    nationalIdImage = json['nationalIdImage']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sellerId'] = sellerId;
    data['businessLogo'] = businessLogo;
    data['businessEmail'] = businessEmail;
    data['businessShopName'] = businessShopName;
    data['businessType'] = businessType;
    data['vatRegistrationNumber'] = vatRegistrationNumber;
    data['city'] = city;
    data['street'] = street;
    data['postalCode'] = postalCode;
    data['businessPhoneNumber'] = businessPhoneNumber;
    data['nationalId'] = nationalId;
    data['taxIdentificationNumber'] = taxIdentificationNumber;
    data['nationalIdImage'] = nationalIdImage;
    return data;
  }
}
