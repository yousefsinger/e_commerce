import 'package:e_commerce/domain/entites/LoginResponseEntity.dart';

class LoginResponseDm extends LoginResponseEntity{
  LoginResponseDm({
      super.message,
      super.user,
      super.token,
      super.statusMsg,
  });

  LoginResponseDm.fromJson(dynamic json) {
    message = json['message'];
    statusMsg = json['statusMsg'];
    user = json['user'] != null ? LoginUserDM.fromJson(json['user']) : null;
    token = json['token'];
  }



}

class LoginUserDM extends LoginUserEntity{
  LoginUserDM({
      super.name,
      super.email,
      this.role,});

  LoginUserDM.fromJson(dynamic json) {
    name = json['name'];
    email = json['email'];
    role = json['role'];
  }

  String? role;


}