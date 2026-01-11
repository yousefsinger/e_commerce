import 'package:dartz/dartz.dart';
import 'package:e_commerce/domain/entites/LoginResponseEntity.dart';
import 'package:e_commerce/domain/repositoris/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

import '../../core/errors/failures.dart';
import '../entites/RegisterResponseEntity.dart';
@injectable
class LoginUseCase{
  AuthRepository authRepository ;
  LoginUseCase({required this.authRepository});
  Future<Either<Failures, LoginResponseEntity>>  invoke(
      String email, String password,){
    return authRepository.login( email, password, );
  }
}