import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/domain/entites/ProductResponseEntity.dart';

abstract class ProductTabStatus{}
class  ProductTabInitialStatus extends ProductTabStatus {}
class  ProductTabLoadingStatus extends ProductTabStatus {}
class  ProductTabErrorStatus extends ProductTabStatus {
  Failures failures;
  ProductTabErrorStatus({required this.failures});
}
class  ProductTabSuccessStatus extends ProductTabStatus {
  ProductResponseEntity productResponseEntity;
  ProductTabSuccessStatus({required this.productResponseEntity});
}
