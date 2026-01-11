import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/utils/app_stayles.dart';
import 'package:e_commerce/domain/entites/ProductResponseEntity.dart';
import 'package:e_commerce/features/ui/widgets/custom_text_product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductTabItem extends StatelessWidget {
  ProductEntity product;
   ProductTabItem({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 237.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.primaryColor, width: 1)),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: CachedNetworkImage(
                    width: 200.w,
                    height: 120.h,
                    fit: BoxFit.cover,
                    imageUrl:product.imageCover??'',
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryDarkColor,
                      ),
                    ),
                    errorWidget: (context, url, error) => const Icon(
                      Icons.error,
                      color: Colors.red,
                    ),
                  ),
                ),
                Positioned(
                    right: 8.w,
                    top: 8.h,
                    child: CircleAvatar(
                      backgroundColor: AppColors.whiteColor,
                      radius: 20.r,
                      child: IconButton(
                          onPressed: () {},
                          iconSize: 25,
                          icon: Icon(
                            Icons.favorite_border_rounded,
                            color: AppColors.primaryColor,
                          )),
                    ))
              ],
            ),
            SizedBox(height: 8.h,),
            CustomTextProductItem(
                text: product.title??'',
                textStyle: AppStyles.regular14PrimaryDark),
            SizedBox(
              height: 5.h,
            ),
            Row(
              children: [
                CustomTextProductItem(
                    text: 'EGP ${product.price} ',
                    textStyle: AppStyles.regular14PrimaryDark),
                SizedBox(
                  width: 5.w,
                ),
                CustomTextProductItem(
                    text: '${product.price!*2} EGP ',
                    textStyle: AppStyles.regular12PrimaryDark
                        .copyWith(decoration: TextDecoration.lineThrough)),
              ],
            ),
            SizedBox(
              height: 1.h,
            ),
            Row(
              children: [
                CustomTextProductItem(
                    text: 'Review (${product.ratingsAverage}) ',
                    textStyle: AppStyles.regular14PrimaryDark),
                Icon(
                  Icons.star,
                  color: Colors.yellow,
                  size: 25,
                ),
                Spacer(),
                IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.add_circle,
                      color: AppColors.primaryColor,
                    ))
              ],
            )
          ],
        ),
      ),
    );
  }
}
