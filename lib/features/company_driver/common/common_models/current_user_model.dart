class CurrentUserData {
  String? sId;
  String? fullName;
  String? email;
  String? phoneNumber;
  String? profilePicture;
  bool? isSeller;
  String? role;

  CurrentUserData({
    this.sId,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.profilePicture,
    this.isSeller,
    this.role,
  });

  CurrentUserData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    profilePicture = json['profilePicture'];
    isSeller = json['isSeller'];
    role = json['role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phoneNumber'] = phoneNumber;
    data['profilePicture'] = profilePicture;
    data['isSeller'] = isSeller;
    data['role'] = role;
    return data;
  }
}










