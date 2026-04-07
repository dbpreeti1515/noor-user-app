class SignUpModel {
  String? sId;
  String? fullName;
  String? email;
  String? phoneNumber;
  String? role;
  String? profilePicture;
  bool? isVerified;
  bool? termsAndConditions;
  String? language;

  SignUpModel({
    this.sId,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.role,
    this.profilePicture,
    this.isVerified,
    this.termsAndConditions,
    this.language,
  });

  SignUpModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    role = json['role'];
    profilePicture = json['profilePicture'];
    isVerified = json['isVerified'];
    termsAndConditions = json['termsAndConditions'];
    language = json['language'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phoneNumber'] = phoneNumber;
    data['role'] = role;
    data['profilePicture'] = profilePicture;
    data['isVerified'] = isVerified;
    data['termsAndConditions'] = termsAndConditions;
    data['language'] = language;
    return data;
  }
}






