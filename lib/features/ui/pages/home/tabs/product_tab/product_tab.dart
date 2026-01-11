import 'package:e_commerce/core/di/di.dart';
import 'package:e_commerce/core/utils/app_routes.dart';
import 'package:e_commerce/features/ui/pages/home/tabs/product_tab/cubit/product_tab_status.dart';
import 'package:e_commerce/features/ui/pages/home/tabs/product_tab/cubit/product_tab_view_model.dart';
import 'package:e_commerce/features/ui/widgets/product_tab_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/utils/app_colors.dart';

class ProductTab extends StatelessWidget {
  ProductTabViewModel viewModel =getIt<ProductTabViewModel>();
   ProductTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductTabViewModel ,ProductTabStatus>(
      bloc: viewModel..getAllProduct(),
      builder: (context,state){
        if(state is ProductTabLoadingStatus){
          return  Center(
            child: CircularProgressIndicator(
              color: AppColors.primaryColor,
            ),
          );
        }
        else if(state is ProductTabErrorStatus){
          return Center(child: Text(state.failures.errorMsg),);
        }else if(state is ProductTabSuccessStatus){
         return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                    childAspectRatio: 2/3.h,
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h
                ),
                    itemCount: state.productResponseEntity.data!.length,
                    itemBuilder: (context, index){
                      return InkWell(onTap: (){
                        Navigator.pushNamed(context, AppRoutes.productDetailsRoute,
                        arguments: state.productResponseEntity.data![index]);

                      },
                        child:ProductTabItem(product: state.productResponseEntity.data![index],) ,);
                    }),
              )
            ],
          );
        }else {
          return Container();
        }

      },
    );
  }
}
