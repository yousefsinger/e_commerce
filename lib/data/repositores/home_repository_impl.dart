import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/domain/entites/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerce/domain/entites/ProductResponseEntity.dart';
import 'package:e_commerce/domain/repositoris/data_sources/remote_data_source/home_remote_data_source.dart';
import 'package:e_commerce/domain/repositoris/home/home_repository.dart';
import 'package:injectable/injectable.dart';
@Injectable(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository{
  HomeRemoteDataSource homeRemoteDataSource;
  HomeRepositoryImpl({required this.homeRemoteDataSource});
  @override
  Future<Either<Failures, CategoryOrBrandResponseEntity>> getAllCategories() async{
   var either =await homeRemoteDataSource.getAllCategories();
   return either.fold((error) =>Left(error), (response)=>Right(response));
  }

  @override
  Future<Either<Failures, CategoryOrBrandResponseEntity>> getAllBrands()async {
    var either =await homeRemoteDataSource.getAllBrands();
    return either.fold((error) =>Left(error), (response)=>Right(response));
  }

  @override
  Future<Either<Failures, ProductResponseEntity>> getAllProduct()async {
    var either =await homeRemoteDataSource.getAllProduct();
    return either.fold((error) =>Left(error), (response)=>Right(response));
  }
}