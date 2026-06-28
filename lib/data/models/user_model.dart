import 'package:flutter/cupertino.dart';

class UserModel{
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String phone;


  String get fullName {
    return "$firstName $lastName";
  }

  UserModel({
  required this.id,
  required this.email,
  required this.firstName,
  required this.lastName,
  required this.phone,

});

//  factory UserModel.fromJson(Map<String, dynamic> json) {
//    return UserModel(
//        id: json['id'],
//        email: json['email'],
//        firstName: json['firstName'],
//        lastName: json['lastName'],
//        mobile: json['mobile']
//    );

//   }

factory UserModel.fromJson(Map<String, dynamic> json) {
  return UserModel(
    id: json['_id'] ?? '',
    email: json['email'] ?? '',
    firstName: json['first_name'] ?? '',
    lastName: json['last_name'] ?? '',
    phone: json['phone'] ?? '',
  );
}
  Map<String, dynamic> toJson() {
   return {
     '_id' : id,
     'email' : email,
     'first_name' : firstName,
     'last_name' : lastName,
     'phone' : phone,
   };
  }



}
