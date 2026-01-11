import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevetedButton extends StatelessWidget {
  String text;
  Color backgroundColor ;
  TextStyle textStyle;
  void Function()? onPressed;
   CustomElevetedButton({super.key,
    required this.textStyle ,
    required this.text ,
    required this.backgroundColor ,
    required this.onPressed ,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed:onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 2.w,vertical: 15.h),
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16))
          )
        ),
        child: Center(child: Text(text ,style: textStyle,))) ;
  }
}
