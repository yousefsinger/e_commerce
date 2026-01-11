import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/domain/entites/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerce/domain/use_case/get_all_brands_use_case.dart';
import 'package:e_commerce/domain/use_case/get_all_categories_use_case.dart';
import 'package:e_commerce/features/ui/pages/home/tabs/home_tab/cubit/home_tab_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../../core/utils/app_assets.dart';
@injectable
class HomeTabViewModel extends Cubit<HomeTabStates> {
  final GetAllCategoriesUseCase getAllCategoriesUseCase;
  final GetAllBrandsUseCase getAllBrandsUseCase;

  HomeTabViewModel({
    required this.getAllCategoriesUseCase,
    required this.getAllBrandsUseCase,
  }) : super(HomeTabInitialStates());

  List<CategoryOrBrandEntity> categoriesList = [];
  List<CategoryOrBrandEntity> brandsList = [];
  List<String> imagesList = [
    AppAssets.announcement1,
    AppAssets.announcement2,
    AppAssets.announcement3,
  ];

  void getALlCategories() async {
    emit(HomeTabLoadingState());

    final either = await getAllCategoriesUseCase.invoke();
    either.fold(
          (error) => emit(HomeTabErrorState(error)),
          (response) {
        categoriesList = response.data!;
        emit(HomeTabSuccessState(
          categories: categoriesList,
          brands: brandsList,
        ));
      },
    );
  }

  void getALlBrands() async {
    final either = await getAllBrandsUseCase.invoke();
    either.fold(
          (error) => emit(HomeTabErrorState(error)),
          (response) {
        brandsList = response.data!;
        emit(HomeTabSuccessState(
          categories: categoriesList,
          brands: brandsList,
        ));
      },
    );
  }
}
