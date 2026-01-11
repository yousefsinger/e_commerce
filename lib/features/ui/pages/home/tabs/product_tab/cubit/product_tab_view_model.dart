import 'package:e_commerce/domain/entites/ProductResponseEntity.dart';
import 'package:e_commerce/domain/use_case/get_all_product_use_case.dart';
import 'package:e_commerce/features/ui/pages/home/tabs/product_tab/cubit/product_tab_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class ProductTabViewModel extends Cubit<ProductTabStatus> {
  GetAllProductUseCase getAllProductUseCase;

  ProductTabViewModel({required this.getAllProductUseCase})
      : super(ProductTabInitialStatus());
List<ProductEntity>productList =[];
  void getAllProduct() async{
    emit(ProductTabLoadingStatus());
    var either =await getAllProductUseCase.invoke();
    either.fold((error){
      emit(ProductTabErrorStatus(failures: error));
    }, (response){
      productList=response.data!;
      emit(ProductTabSuccessStatus(productResponseEntity: response));
    });
  }
}
