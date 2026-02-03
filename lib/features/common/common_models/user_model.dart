class CurrentUserModel {
  String? sId;
  String? fullName;
  String? email;
  String? phoneNumber;
  String? profilePicture;
  String? role;

  CurrentUserModel({
    this.sId,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.profilePicture,
    this.role,
  });

  CurrentUserModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    profilePicture = json['profilePicture'];
    role = json['role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phoneNumber'] = phoneNumber;
    data['profilePicture'] = profilePicture;
    data['role'] = role;
    return data;
  }
}
