import 'package:e_commerce/core/di/di.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/utils/app_stayles.dart';
import 'package:e_commerce/domain/entites/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerce/features/ui/pages/home/tabs/home_tab/cubit/home_tab_states.dart';
import 'package:e_commerce/features/ui/pages/home/tabs/home_tab/cubit/home_tab_view_model.dart';
import 'package:e_commerce/features/ui/widgets/category_brand_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTab extends StatelessWidget {
  HomeTabViewModel viewModel = getIt<HomeTabViewModel>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 50.h,
          ),
          buildAnnouncement(images:viewModel.imagesList),
          SizedBox(
            height: 24.h,
          ),
          lineBreak('Categories'),
          BlocBuilder<HomeTabViewModel, HomeTabStates>(
            bloc: viewModel..getALlCategories(),
            builder: (context, state) {
              if (state is HomeTabLoadingState) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                );
              } else if (state is HomeTabErrorState) {
                return Center(
                  child: Text(state.failures.errorMsg),
                );
              } else if (state is HomeTabSuccessState) {
                return buildCategoryBrandSec(list: state.categories);
              } else {
                return Container();
              }
            },
          ),
          lineBreak('Home Appliance'),
          BlocBuilder<HomeTabViewModel, HomeTabStates>(
            bloc: viewModel..getALlBrands(),
            builder: (context, state){
              if (state is HomeTabLoadingState) {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                );
              } else if (state is HomeTabErrorState) {
                return Center(
                  child: Text(state.failures.errorMsg),
                );
              } else if (state is HomeTabSuccessState) {
                return buildCategoryBrandSec(list: state.brands);
              } else {
                return Container();
              }
            }
          ),
        ],
      ),
    );
  }

  ImageSlideshow buildAnnouncement({required List<String> images}) {
    return ImageSlideshow(
        indicatorColor: AppColors.primaryColor,
        autoPlayInterval: 3000,
        initialPage: 0,
        isLoop: true,
        indicatorBackgroundColor: AppColors.whiteColor,
        indicatorBottomPadding: 15.h,
        indicatorPadding: 8.w,
        height: 190.h,
        children: images.map((url) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Image.asset(
              url,
              fit: BoxFit.cover,
            ),
          );
        }).toList());
  }

  Widget lineBreak(String name) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          name,
          style: AppStyles.medium18PrimaryDark,
        ),
        TextButton(
            onPressed: () {},
            child: Text(
              'view all',
              style: AppStyles.regular12PrimaryDark,
            )),
      ],
    );
  }

  SizedBox buildCategoryBrandSec({required List<CategoryOrBrandEntity> list}) {
    return SizedBox(
      height: 250.h,
      width: double.infinity,
      child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16.h,
            crossAxisSpacing: 16.w,
          ),
          itemCount: list.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return CategoryBrandItem(item: list[index]);
          }),
    );
  }
}
