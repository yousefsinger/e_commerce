import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_colors.dart';

class CustomTextFormField extends StatefulWidget {
  Color? filledColor;
  Color borderColor;
  String? hintText;
  TextStyle? hintStyle;
  Widget? label;
  TextStyle? labelStyle;
  Widget? suffixIcon;
  Widget? prefixIcon;
  TextEditingController? controller;
  String? Function(String?)? validator;
  TextInputType? keyboardType;
  bool isObscureText;
  bool isPassword;
  TextStyle? textStyle;
  bool readOnly;

  CustomTextFormField({super.key,
    this.textStyle,
    this.controller,
    this.prefixIcon,
    this.hintText,
    this.hintStyle,
    this.borderColor = AppColors.whiteColor,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.suffixIcon,
    this.labelStyle,
    this.label,
    this.filledColor = AppColors.whiteColor,
    this.isObscureText = false,
    this.isPassword = false,
    this.readOnly = false
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(top: 12.h ,bottom: 20.h),
      child: TextFormField(
        style: widget.textStyle,
        obscureText: widget.isObscureText,
        controller: widget.controller,
        validator: widget.validator,
        readOnly: widget.readOnly,
        decoration: InputDecoration(
            filled: true,
            fillColor: widget.filledColor,
            hintStyle: widget.hintStyle,
            hintText: widget.hintText,
            labelStyle: widget.labelStyle,
            label: widget.label,
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.isPassword ?
            IconButton(onPressed: () {
              widget.isObscureText = !widget.isObscureText;
              setState(() {

              });
            },
                icon: Icon(widget.isObscureText ? Icons.visibility_off
                    : Icons.visibility)):widget.suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: widget.borderColor ,width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: widget.borderColor ,width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.red ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.red ),
          ),
        ),
      ),
    );
  }
}
