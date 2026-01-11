import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/domain/entites/LoginResponseEntity.dart';
import 'package:e_commerce/domain/entites/RegisterResponseEntity.dart';

abstract class AuthRepository {
  Future<Either<Failures, RegisterResponseEntity>> register(String name,
      String email, String password, String rePassword, String phone);
  Future<Either<Failures, LoginResponseEntity>> login(
      String email, String password,);
}
