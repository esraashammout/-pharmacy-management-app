// To parse this JSON data, do
//
//     final phermacyLoginModel = phermacyLoginModelFromJson(jsonString);

import 'dart:convert';

PhermacyLoginModel phermacyLoginModelFromJson(String str) => PhermacyLoginModel.fromJson(json.decode(str));

String phermacyLoginModelToJson(PhermacyLoginModel data) => json.encode(data.toJson());
class PhermacyLoginModel {
  List<Datum> data;
  int status;
  String message;
  PhermacyLoginModel({
    required this.data,
    required this.status,
    required this.message,
  });
  factory PhermacyLoginModel.fromJson(Map<String, dynamic> json) => PhermacyLoginModel(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    status: json["status"],
    message: json["message"],
  );
  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "status": status,
    "message": message,
  };
}
class Datum {
  User user;
  String token;
  Datum({
    required this.user,
    required this.token,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    user: User.fromJson(json["user"]),
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "user": user.toJson(),
    "token": token,
  };
}

class User {
  int id;
  String email;
  String mobile;
  DateTime createdAt;
  DateTime updatedAt;

  User({
    required this.id,
    required this.email,
    required this.mobile,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    email: json["email"],
    mobile: json["mobile"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "mobile": mobile,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
