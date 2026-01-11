import 'package:flutter/material.dart';

import 'app_stayles.dart';

class DialogUtils {
  static void showLoading(

      {required BuildContext context, required String msg}) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    msg,
                    style: AppStyles.medium18Headers,
                  ),
                )
              ],
            ),
          );
        });
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMessage({
    required BuildContext context,
    required String msg,
    String title = '',
    String? posActionName,
    Function? posAction,
    String? negActionName,
    Function? negAction,
  }) {
    List<Widget> actions = [];
    if (posActionName != null) {
      actions.add(TextButton(
          onPressed: () {
            Navigator.pop(context);
            posAction?.call();
          },
          child: Text(posActionName,style: AppStyles.medium18Headers)));
    }
    if (negActionName != null) {
      actions.add(TextButton(
          onPressed: () {
            Navigator.pop(context);
            negAction?.call();
          },
          child: Text(negActionName,style: AppStyles.medium18Headers)));
    }
    showDialog(
        context: context,
        builder: (context){
          return AlertDialog(
            content:Text(msg ,style: AppStyles.medium18Headers,) ,
            title: Text(title ,style: AppStyles.medium18Headers,),
            actions: actions,
          );
        });
  }
}
