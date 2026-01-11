
import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce/core/utils/app_stayles.dart';
import 'package:e_commerce/domain/entites/CategoryOrBrandResponseEntity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_colors.dart';

class CategoryBrandItem extends StatelessWidget {
CategoryOrBrandEntity item ;
CategoryBrandItem({required this.item});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 8,
        child: CachedNetworkImage(
          width: double.infinity,
          height: 10.h,
          fit: BoxFit.cover,
          imageUrl: item.image??"",
          imageBuilder: (context, imageProvider) {
            return CircleAvatar(
              backgroundImage: imageProvider,
              radius: 50.r,
            );
          },
          placeholder: (context, url) => const Center(
            child: CircularProgressIndicator(
              color: AppColors.primaryColor,
            ),
          ),
          errorWidget: (context, url, error) => const Icon(
            Icons.error,
            color: Colors.red,
          ),
        )),


        SizedBox(
          height: 8.h,
        ),
        Expanded(
            flex: 4,
            child: Text(
              textAlign: TextAlign.center,
              item.name??'',
              style: AppStyles.regular14PrimaryDark,
            ))
      ],
    );
  }
}
