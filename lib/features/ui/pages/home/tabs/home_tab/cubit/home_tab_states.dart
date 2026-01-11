import 'package:e_commerce/core/errors/failures.dart';

import '../../../../../../../domain/entites/CategoryOrBrandResponseEntity.dart';

abstract class HomeTabStates {}

class HomeTabInitialStates extends HomeTabStates {}

class HomeTabLoadingState extends HomeTabStates {}

class HomeTabErrorState extends HomeTabStates {
  Failures failures;
  HomeTabErrorState(this.failures);
}

class HomeTabSuccessState extends HomeTabStates {
  final List<CategoryOrBrandEntity> categories;
  final List<CategoryOrBrandEntity> brands;

  HomeTabSuccessState({
    required this.categories,
    required this.brands,
  });

  HomeTabSuccessState copyWith({
    List<CategoryOrBrandEntity>? categories,
    List<CategoryOrBrandEntity>? brands,
  }) {
    return HomeTabSuccessState(
      categories: categories ?? this.categories,
      brands: brands ?? this.brands,
    );
  }
}
