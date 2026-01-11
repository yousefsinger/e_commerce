import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/utils/app_stayles.dart';
import 'package:e_commerce/domain/entites/ProductResponseEntity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int productCounter = 0;
  int selectedColor = 0;
  int selectedSize = 0;
  double totalPrice = 0;
  List<int> sizes = [35, 38, 39, 40];
  List<Color> color = [
    Colors.red,
    Colors.blueAccent,
    Colors.green,
    Colors.yellow,
  ];

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as ProductEntity;
    return Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.primaryColor),
          title: Text(
            'Product Details',
            style: AppStyles.medium20PrimaryDark,
          ),
          centerTitle: true,
          actions: [
            IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.search,
                  color: AppColors.primaryColor,
                  size: 30,
                )),
            IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.shopping_cart_outlined,
                  color: AppColors.primaryColor,
                  size: 30,
                ))
          ],
        ),
        body: SingleChildScrollView(
            child:
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 8.h),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            ImageSlideshow(
                                indicatorColor: AppColors.primaryColor,
                                autoPlayInterval: 3000,
                                initialPage: 0,
                                isLoop: true,
                                indicatorBackgroundColor: AppColors.whiteColor,
                                indicatorBottomPadding: 15.h,
                                indicatorPadding: 8.w,
                                height: 190.h,
                                children: args.images!.map((url) {
                  return ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: CachedNetworkImage(
                        width: double.infinity,
                        height: 120.h,
                        fit: BoxFit.cover,
                        imageUrl: url,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        ),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.error,
                          color: Colors.red,
                        ),
                      ));
                                }).toList()),
                            SizedBox(
                              height: 24.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                                    args.title ?? '',
                                                    style: AppStyles.medium18Headers,
                                  ),
                                ),
                                Text(
                  'EGP ${args.price}',
                  style: AppStyles.medium18Headers,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 16.h,
                            ),
                            Row(
                              children: [
                                Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(20.r)),
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: Text(
                      '${args.sold} sold',
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles.medium14PrimaryDark,
                    )),
                                SizedBox(
                  width: 16.w,
                                ),
                                Icon(
                  Icons.star,
                  color: Colors.yellow,
                  size: 25,
                                ),
                                SizedBox(
                  width: 4.w,
                                ),
                                Expanded(
                  child: Text(
                    "${args.ratingsAverage} (${args.ratingsQuantity})",
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.regular14PrimaryDark,
                  ),
                                ),
                                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.h),
                  child: Row(
                    children: [
                      InkWell(
                          onTap: () {
                            if (productCounter != 0) {
                              productCounter--;
                              //todo: get unit price first
                              // assuming unit price is 500
                              totalPrice -= 500;
                              setState(() {});
                            }
                          },
                          child: Icon(
                            Icons.remove_circle_outline,
                            size: 20.w,
                            color: AppColors.whiteColor,
                          )),
                      SizedBox(
                        width: 18.w,
                      ),
                      AutoSizeText(
                        '$productCounter',
                        style: AppStyles.medium18White,
                      ),
                      SizedBox(
                        width: 18.w,
                      ),
                      InkWell(
                          onTap: () {
                            productCounter++;
                            //todo: get unit price first
                            // assuming unit price is 500
                            totalPrice += 500;
                            setState(() {});
                          },
                          child: Icon(
                            Icons.add_circle_outline,
                            color: AppColors.whiteColor,
                            size: 20.w,
                          )),
                    ],
                  ),
                                ),
                              ],
                            ),
                    SizedBox(
                      height: 8.h,
                    ),
                    Text(
                      args.description??'',
                      style: AppStyles.medium18Headers,
                    ),
                    SizedBox(
                      height: 8.h,
                    ),
                    ReadMoreText(
                      args.description??'',
                      style: AppStyles.medium14PrimaryDark,
                      trimExpandedText: ' Read Less',
                      trimCollapsedText: ' Read More',
                      trimLines: 2,
                      trimMode: TrimMode.Line,
                      colorClickableText: AppColors.primaryColor,
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    Text('Size', style: AppStyles.medium18Headers),
                    _buildSizeSection(),
                    Text('Color', style: AppStyles.medium18Headers),
                    _buildColorSection(),
                    _buildPriceSection(args),
                          ]),
                )));
  }
  Widget _buildColorSection() {
    return Container(
      margin: EdgeInsets.only(top: 8.h),
      height: 45.h,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedSize = index;
                });
              },
              child: CircleAvatar(
                radius: 20.r,
                backgroundColor: color[index],
                child: Align(
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.check,
                      color: index == selectedSize
                          ? AppColors.whiteColor
                          : Colors.transparent,
                    )),
              ),
            );
          },
          separatorBuilder: (context, index) => SizedBox(
            width: 17.w,
          ),
          itemCount: color.length),
    );
  }

  Widget _buildSizeSection() {
    return Container(
      margin: EdgeInsets.only(top: 8.h, bottom: 24.h),
      height: 45.h,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedColor = index;
                });
              },
              child: CircleAvatar(
                radius: 22.r,
                backgroundColor: index == selectedColor
                    ? AppColors.primaryColor
                    : Colors.transparent,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 9.h),
                  child: Text(
                    '${sizes[index]}',
                    style: AppStyles.regular14PrimaryDark.copyWith(
                        color: index == selectedColor
                            ? AppColors.whiteColor
                            : AppColors.primaryColor),
                  ),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) => SizedBox(
            width: 17.w,
          ),
          itemCount: sizes.length),
    );
  }

  Widget _buildPriceSection(ProductEntity args) {
    return Container(
      margin: EdgeInsets.only(top: 48.h),
      child: Row(
        children: [
          Column(
            children: [
              Text(
                ' Total price',
                style: AppStyles.medium18Headers
                    .copyWith(color: AppColors.primaryDarkColor.withOpacity(0.6)),
              ),
              SizedBox(
                height: 12.h,
              ),
              Text(' EGP ${args.price}', style: AppStyles.medium18Headers)
            ],
          ),
          SizedBox(
            width: 33.w,
          ),
          Expanded(
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17.r)),
                  backgroundColor: AppColors.primaryColor,
                  padding:
                  EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
                ),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.add_shopping_cart,
                      color: AppColors.whiteColor,
                    ),
                    SizedBox(
                      width: 15.w,
                    ),
                    AutoSizeText("Add To Cart", style: AppStyles.medium18White),
                  ],
                )),
          )
        ],
      ),
    );
  }
}
