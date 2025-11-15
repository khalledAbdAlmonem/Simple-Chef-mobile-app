// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Usermodel {
  String username;
  String password;
  String name;
  String phone;
  String brandName;
  String minimumCharge;
  String description;
  String lacation;
  String imageNetWork;
  Usermodel({
    required this.username,
    required this.password,
    this.name = "",
    this.minimumCharge = "",
    this.description = "",
    this.lacation = "" ,
    this.imageNetWork = "" ,
    this.phone = "",
    this.brandName = "",
  });

  Usermodel copyWith({
    String? username,
    String? password,
  }) {
    return Usermodel(
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'password': password,
    };
  }

  factory Usermodel.fromMap(Map<String, dynamic> map) {
    return Usermodel(
      username: map['username'] as String,
      password: map['password'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Usermodel.fromJson(String source) => Usermodel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Usermodel(username: $username, password: $password)';

  @override
  bool operator ==(covariant Usermodel other) {
    if (identical(this, other)) return true;
  
    return 
      other.username == username &&
      other.password == password;
  }

  @override
  int get hashCode => username.hashCode ^ password.hashCode;
}
