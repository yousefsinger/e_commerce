import 'package:dartz/dartz.dart';
import 'package:e_commerce/domain/entites/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerce/domain/repositoris/home/home_repository.dart';
import 'package:injectable/injectable.dart';

import '../../core/errors/failures.dart';
@injectable
class GetAllCategoriesUseCase{
  HomeRepository homeRepository ;
  GetAllCategoriesUseCase({required this.homeRepository});
  Future<Either<Failures, CategoryOrBrandResponseEntity >>invoke(){
    return homeRepository.getAllCategories();
  }
}