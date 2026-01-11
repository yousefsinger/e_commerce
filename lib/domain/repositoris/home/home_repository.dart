import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/domain/entites/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerce/domain/entites/ProductResponseEntity.dart';

abstract class HomeRepository{
   Future <Either<Failures ,CategoryOrBrandResponseEntity>>getAllCategories();
   Future <Either<Failures ,CategoryOrBrandResponseEntity>>getAllBrands();
   Future <Either<Failures ,ProductResponseEntity>>getAllProduct();
}