import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/utils/app_routes.dart';
import 'package:e_commerce/core/utils/app_stayles.dart';
import 'package:e_commerce/core/utils/dialogs_utils.dart';
import 'package:e_commerce/core/utils/validators.dart';
import 'package:e_commerce/features/ui/auth/login/cubit/login_states.dart';
import 'package:e_commerce/features/ui/auth/login/cubit/login_view_model.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/di.dart';
import '../../../../core/utils/app_assets.dart';
import '../../widgets/custom_eleveted_button.dart';
import '../../widgets/custom_text_form_field.dart';
import '../../widgets/text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  LoginViewModel viewModel =getIt<LoginViewModel>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginViewModel ,LoginStates>(
      listener:(context ,state){
        if(state is LoginLoadingState){
          DialogUtils.showLoading(context: context, msg: 'Loading....');

        }else if(state is LoginErrorState){
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context, msg: state.failures.errorMsg,
          posActionName: 'Ok',title: 'Error');

        }else if (state is LoginSuccessState){
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context, msg: 'Login Successfully',
              posActionName: 'Ok',title: 'Success',posAction: (){
            Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);
              });
        }
      } ,
      bloc: viewModel,
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: viewModel.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      top: 90.h, bottom: 87.h, right: 97.w, left: 97.w),
                  child: Image.asset(AppAssets.routeLogo),
                ),
                Text(
                  'Welcome Back To Route',
                  style: AppStyles.semi24White,
                ),
                Text(
                  'Please sign in with your mail',
                  style: AppStyles.light16White,
                ),
                SizedBox(
                  height: 25.h,
                ),
                TextItem(text: 'Email'),
                CustomTextFormField(
                  isPassword: false,
                  isObscureText: false,
                  keyboardType: TextInputType.emailAddress,
                  hintText: 'enter your email',
                  hintStyle: AppStyles.light18HintText,
                  validator: AppValidators.validateEmail,
                  controller: viewModel.emailController,
                ),
                TextItem(text: 'Password'),
                CustomTextFormField(
                  isPassword: true,
                  isObscureText: true,
                  keyboardType: TextInputType.visiblePassword,
                  hintText: 'enter your password',
                  hintStyle: AppStyles.light18HintText,
                  validator: AppValidators.validatePassword,
                  controller: viewModel.passwordController,
                ),
                Row(mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: (){},
                      child: Text(
                        'Forgot password',
                        style: AppStyles.regular18White,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 45.h,
                ),
                CustomElevetedButton(
                    textStyle: AppStyles.semi20Primary,
                    text: 'Login',
                    backgroundColor: AppColors.whiteColor,
                    onPressed: () {
                      viewModel.login();
                    }),
                SizedBox(
                  height: 25.h,
                ),

                Center(child: TextButton(onPressed: (){
                  Navigator.pushReplacementNamed(context, AppRoutes.registerRoute);
                },
                    child: Text('Don’t have an account? Create Account',style: AppStyles.medium16White,)))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
