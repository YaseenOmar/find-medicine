class LoginResponseModel {
  UserModel? user;
  String? token;

  LoginResponseModel();

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? UserModel.fromJson(json['user']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['token'] = token;
    return data;
  }
}

class UserModel {
  int? id;
  String? email;
  String? phone;
  String? userType;
  String? status;
  String? emailVerifiedAt;
  String? lastLoginAt;
  String? createdAt;
  String? firstName;
  String? lastName;
  String? dateOfBirth;
  String? gender;
  String? profileImage;
  String? language;

  UserModel();

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    phone = json['phone'];
    userType = json['user_type'];
    status = json['status'];
    emailVerifiedAt = json['email_verified_at'];
    lastLoginAt = json['last_login_at'];
    createdAt = json['created_at'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    dateOfBirth = json['date_of_birth'];
    gender = json['gender'];
    profileImage = json['profile_image'];
    language = json['language'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['email'] = email;
    data['phone'] = phone;
    data['user_type'] = userType;
    data['status'] = status;
    data['email_verified_at'] = emailVerifiedAt;
    data['last_login_at'] = lastLoginAt;
    data['created_at'] = createdAt;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['date_of_birth'] = dateOfBirth;
    data['gender'] = gender;
    data['profile_image'] = profileImage;
    data['language'] = language;
    return data;
  }
}