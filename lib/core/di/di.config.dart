// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/data_sources/remote_data_source/auth_remote_data_source_impl.dart'
    as _i373;
import '../../data/data_sources/remote_data_source/home_remote_data_source_impl.dart'
    as _i886;
import '../../data/repositores/auth_repository_impl.dart' as _i799;
import '../../data/repositores/home_repository_impl.dart' as _i268;
import '../../domain/repositoris/auth/auth_repository.dart' as _i9;
import '../../domain/repositoris/data_sources/remote_data_source/auth_remote_data_source.dart'
    as _i703;
import '../../domain/repositoris/data_sources/remote_data_source/home_remote_data_source.dart'
    as _i64;
import '../../domain/repositoris/home/home_repository.dart' as _i650;
import '../../domain/use_case/get_all_brands_use_case.dart' as _i1067;
import '../../domain/use_case/get_all_categories_use_case.dart' as _i83;
import '../../domain/use_case/get_all_product_use_case.dart' as _i371;
import '../../domain/use_case/login_use_case.dart' as _i461;
import '../../domain/use_case/register_use_case.dart' as _i78;
import '../../features/ui/auth/login/cubit/login_view_model.dart' as _i245;
import '../../features/ui/auth/register/cubit/register_view_model.dart'
    as _i873;
import '../../features/ui/pages/home/tabs/home_tab/cubit/home_tab_view_model.dart'
    as _i123;
import '../../features/ui/pages/home/tabs/product_tab/cubit/product_tab_view_model.dart'
    as _i894;
import '../api/api_manager.dart' as _i1047;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i1047.ApiManager>(() => _i1047.ApiManager());
    gh.factory<_i64.HomeRemoteDataSource>(() =>
        _i886.HomeRemoteDataSourceImpl(apiManager: gh<_i1047.ApiManager>()));
    gh.factory<_i703.AuthRemoteDataSource>(() =>
        _i373.AuthRemoteDataSourceImpl(apiManager: gh<_i1047.ApiManager>()));
    gh.factory<_i9.AuthRepository>(() => _i799.AuthRepositoryImpl(
        authRemoteDataSource: gh<_i703.AuthRemoteDataSource>()));
    gh.factory<_i650.HomeRepository>(() => _i268.HomeRepositoryImpl(
        homeRemoteDataSource: gh<_i64.HomeRemoteDataSource>()));
    gh.factory<_i461.LoginUseCase>(
        () => _i461.LoginUseCase(authRepository: gh<_i9.AuthRepository>()));
    gh.factory<_i78.RegisterUseCase>(
        () => _i78.RegisterUseCase(authRepository: gh<_i9.AuthRepository>()));
    gh.factory<_i873.RegisterViewModel>(() =>
        _i873.RegisterViewModel(registerUseCase: gh<_i78.RegisterUseCase>()));
    gh.factory<_i1067.GetAllBrandsUseCase>(() =>
        _i1067.GetAllBrandsUseCase(homeRepository: gh<_i650.HomeRepository>()));
    gh.factory<_i83.GetAllCategoriesUseCase>(() => _i83.GetAllCategoriesUseCase(
        homeRepository: gh<_i650.HomeRepository>()));
    gh.factory<_i371.GetAllProductUseCase>(() =>
        _i371.GetAllProductUseCase(homeRepository: gh<_i650.HomeRepository>()));
    gh.factory<_i123.HomeTabViewModel>(() => _i123.HomeTabViewModel(
          getAllCategoriesUseCase: gh<_i83.GetAllCategoriesUseCase>(),
          getAllBrandsUseCase: gh<_i1067.GetAllBrandsUseCase>(),
        ));
    gh.factory<_i894.ProductTabViewModel>(() => _i894.ProductTabViewModel(
        getAllProductUseCase: gh<_i371.GetAllProductUseCase>()));
    gh.factory<_i245.LoginViewModel>(
        () => _i245.LoginViewModel(loginUseCase: gh<_i461.LoginUseCase>()));
    return this;
  }
}
