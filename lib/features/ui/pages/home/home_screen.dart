import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/features/ui/pages/home/tabs/cubit/home_screen_states.dart';
import 'package:e_commerce/features/ui/pages/home/tabs/cubit/home_screen_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_colors.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});

 HomeScreenViewModel viewModel =HomeScreenViewModel();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeScreenViewModel,HomeStates>(
      bloc: viewModel,
      builder: (context ,state){
        return Scaffold(
          // appBar: buildAppBar(viewModel.indexSelected),
          bottomNavigationBar: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child: Theme(
              data: Theme.of(context)
                  .copyWith(canvasColor: AppColors.primaryColor),
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                showSelectedLabels: false,
                showUnselectedLabels: false,
                elevation: 0,
                iconSize: 24.sp,
                currentIndex: viewModel.indexSelected,
                onTap: viewModel.bottomNavOnTab,
                items: [
                  buildBottomNavItems(
                    index: 0,
                    iconSelectedName: AppAssets.selectedHomeIcon,
                    iconName: AppAssets.unSelectedHomeIcon,
                  ),
                  buildBottomNavItems(
                    index: 1,
                    iconSelectedName: AppAssets.selectedProductIcon,
                    iconName: AppAssets.unSelectedProductIcon,
                  ),
                  buildBottomNavItems(
                    index: 2,
                    iconSelectedName: AppAssets.selectedFavoriteIcon,
                    iconName: AppAssets.unSelectedFavoriteIcon,
                  ),
                  buildBottomNavItems(
                    index: 3,
                    iconSelectedName:AppAssets.selectedUserIcon,
                    iconName: AppAssets.unSelectedUserIcon,
                  ),
                ],
              ),
            ),
          ),
          body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: viewModel.tabs[viewModel.indexSelected]),
        );

      },
    );
  }

  BottomNavigationBarItem buildBottomNavItems({
    required String iconName,
    required int index,
    required String iconSelectedName,
  }) {
    return BottomNavigationBarItem(
      label: '',
      icon: CircleAvatar(
        foregroundColor: viewModel.indexSelected == index ?AppColors.primaryColor:AppColors.whiteColor,
        backgroundColor:viewModel.indexSelected == index ?AppColors.whiteColor:AppColors.transparentColor ,
        radius: 25.r,
        child:Image.asset(viewModel.indexSelected == index ? iconSelectedName : iconName)
      ),
    );
  }
  // PreferredSizeWidget buildAppBar(int index){
  //   return AppBar(
  //
  //
  //   );
  // }
}
