import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/domain/entites/LoginResponseEntity.dart';
import 'package:e_commerce/domain/entites/RegisterResponseEntity.dart';

abstract class LoginStates{}
class LoginInitialState extends LoginStates{}
class LoginLoadingState extends LoginStates{}
class LoginErrorState extends LoginStates{
  Failures failures;
  LoginErrorState({required this.failures});
}
class LoginSuccessState extends LoginStates{
  LoginResponseEntity responseEntity;
  LoginSuccessState({required this.responseEntity});
}