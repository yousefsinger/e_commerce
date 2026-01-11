import 'package:e_commerce/core/utils/app_stayles.dart';
import 'package:flutter/material.dart';

class TextItem extends StatelessWidget {
  String text;
  TextItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text ,style: AppStyles.medium18White,);
  }
}
