import 'package:e_commerce/core/utils/app_routes.dart';
import 'package:e_commerce/core/utils/app_theme.dart';
import 'package:e_commerce/features/ui/auth/login/login_screen.dart';
import 'package:e_commerce/features/ui/auth/register/register_screen.dart';
import 'package:e_commerce/features/ui/pages/home/home_screen.dart';
import 'package:e_commerce/features/ui/pages/product_details_screen/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/di/di.dart';
import 'core/utils/bloc_observer.dart';

void main() {
  configureDependencies();
  Bloc.observer = MyBlocObserver();
  runApp(ecommrece());
}

class ecommrece extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(430, 932),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            initialRoute: AppRoutes.loginRoute,
            routes: {
              AppRoutes.loginRoute: (context) => LoginScreen(),
              AppRoutes.registerRoute: (context) => RegisterScreen(),
              AppRoutes.homeRoute: (context) => HomeScreen(),
              AppRoutes.productDetailsRoute: (context) => ProductDetailsScreen(),
            },
            theme: AppTheme.lightTheme,
          );
        }

    );
  }
}
