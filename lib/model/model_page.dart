import 'package:cloud_firestore/cloud_firestore.dart';

class AuthModel {
  String? name;
  String? email;
  String? password;
  String? confirmPassword;
  String? uid;

  AuthModel({
    this.name,
    this.email,
    this.password,
    this.confirmPassword,
    this.uid,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      name: json["name"],
      email: json["email"],
      password: json["password"],
      confirmPassword: json["confirmPassword"],
      uid: json["uid"],
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email, 'uid': uid};
  }
}

class Commentmodel {
  String? name;
  String? uid;
  String? comment;
  Timestamp? date;

  Commentmodel({this.uid, this.name, this.comment, this.date});

  factory Commentmodel.fromJson(Map<String, dynamic> json) {
    return Commentmodel(
      name: json["name"],
      uid: json["uid"],
      comment: json["comment"],
      date: json["date"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "uid": uid,
      "comment": comment,
      "date": FieldValue.serverTimestamp(),
    };
  }
}
