import 'package:dartz/dartz.dart';
import 'package:e_commerce/domain/repositoris/home/home_repository.dart';
import 'package:injectable/injectable.dart';

import '../../core/errors/failures.dart';
import '../entites/ProductResponseEntity.dart';
@injectable
class GetAllProductUseCase{
  HomeRepository homeRepository;
  GetAllProductUseCase({required this.homeRepository});
  Future<Either<Failures, ProductResponseEntity>> invoke(){
   return homeRepository.getAllProduct();
  }
}