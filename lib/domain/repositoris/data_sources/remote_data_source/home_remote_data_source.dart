import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../entites/CategoryOrBrandResponseEntity.dart';
import '../../../entites/ProductResponseEntity.dart';

abstract class HomeRemoteDataSource{
  Future <Either<Failures ,CategoryOrBrandResponseEntity>>getAllCategories();
  Future <Either<Failures ,CategoryOrBrandResponseEntity>>getAllBrands();
  Future <Either<Failures ,ProductResponseEntity>>getAllProduct();


}