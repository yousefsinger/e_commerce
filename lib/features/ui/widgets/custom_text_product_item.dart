import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class CustomTextProductItem extends StatelessWidget {
  TextStyle textStyle;
  String text;
   CustomTextProductItem({required this.text ,required this.textStyle});

  @override
  Widget build(BuildContext context) {
    return  AutoSizeText(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: textStyle,

    );
  }
}
