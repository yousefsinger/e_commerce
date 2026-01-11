import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/api/api_manager.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/data/model/CategoryOrBrandResponseDM.dart';
import 'package:e_commerce/data/model/ProductResponseDm.dart';
import 'package:e_commerce/domain/entites/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerce/domain/entites/ProductResponseEntity.dart';
import 'package:e_commerce/domain/repositoris/data_sources/remote_data_source/home_remote_data_source.dart';
import 'package:injectable/injectable.dart';

import '../../../core/api/end_points.dart';
@Injectable(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource{
  ApiManager apiManager;
  HomeRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<Either<Failures, CategoryOrBrandResponseDm>> getAllCategories() async{
    try {
      final List<ConnectivityResult> connectivityResult =
          await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.wifi)) {
        var response =
            await apiManager.getData(endPoint: EndPoints.getAllCategories);
        var categoryResponse = CategoryOrBrandResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(categoryResponse);
        } else {
          return Left(ServerError(errorMsg: categoryResponse.message!));
        }
      } else {
        return Left(
            NetworkError(errorMsg: 'No Internet Connection ,Check Internet'));
      }
    } catch (e) {
      return Left(ServerError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<Failures, CategoryOrBrandResponseDm>> getAllBrands()async {
    try {
      final List<ConnectivityResult> connectivityResult =
          await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.wifi)) {
        var response =
            await apiManager.getData(endPoint: EndPoints.getAllBrands);
        var brandResponse = CategoryOrBrandResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(brandResponse);
        } else {
          return Left(ServerError(errorMsg: brandResponse.message!));
        }
      } else {
        return Left(
            NetworkError(errorMsg: 'No Internet Connection ,Check Internet'));
      }
    } catch (e) {
      return Left(ServerError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<Failures, ProductResponseDm>> getAllProduct()async {
    try {
      final List<ConnectivityResult> connectivityResult =
          await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.wifi)) {
        var response =
            await apiManager.getData(endPoint: EndPoints.getAllProduct);
        var productResponse = ProductResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(productResponse);
        } else {
          return Left(ServerError(errorMsg: productResponse.message!));
        }
      } else {
        return Left(
            NetworkError(errorMsg: 'No Internet Connection ,Check Internet'));
      }
    } catch (e) {
      return Left(ServerError(errorMsg: e.toString()));
    }
  }
}