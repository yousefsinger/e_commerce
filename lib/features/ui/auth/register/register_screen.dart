import 'package:e_commerce/core/di/di.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/utils/app_stayles.dart';
import 'package:e_commerce/core/utils/dialogs_utils.dart';
import 'package:e_commerce/core/utils/validators.dart';
import 'package:e_commerce/features/ui/auth/register/cubit/register_states.dart';
import 'package:e_commerce/features/ui/auth/register/cubit/register_view_model.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_routes.dart';
import '../../widgets/custom_eleveted_button.dart';
import '../../widgets/custom_text_form_field.dart';
import '../../widgets/text.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  RegisterViewModel viewModel =getIt<RegisterViewModel>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterViewModel ,RegisterStates>(
      bloc: viewModel,
      listener: (context ,state){
        if(state is RegisterLoadingState){
          DialogUtils.showLoading(context: context, msg: 'Loading...');

        }else if(state is RegisterErrorState){
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context, msg: state.failures.errorMsg,
          posActionName: 'Ok',title: 'Error');

        }else if (state is RegisterSuccessState){
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(context: context, msg :'Register Successfully',
              posActionName: 'Ok',title: 'Success');
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 90.h,bottom: 10.h,right: 97.w ,left: 97.w),
                child: Image.asset(AppAssets.routeLogo),
              ),
              Form(key: viewModel.formKey,
                  child: Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextItem(text: 'Full Name'),
                        CustomTextFormField(
                          isPassword: false,
                          isObscureText: false,
                          keyboardType: TextInputType.name,
                          hintText: 'enter your full name',
                          hintStyle: AppStyles.light18HintText,
                          controller: viewModel.fullNameController,
                          validator: AppValidators.validateFullName,
                        ),
                        TextItem(text: 'Mobile Number'),
                        CustomTextFormField(
                          isPassword: false,
                          isObscureText: false,
                          keyboardType: TextInputType.phone,
                          hintText: 'enter your mobile no.',
                          hintStyle: AppStyles.light18HintText,
                          controller: viewModel.phoneController,
                          validator: AppValidators.validatePhoneNumber,
                        ), TextItem(text: 'E-mail address'),
                        CustomTextFormField(
                          isPassword: false,
                          isObscureText: false,
                          keyboardType: TextInputType.emailAddress,
                          hintText: 'enter your email address',
                          hintStyle: AppStyles.light18HintText,
                          controller: viewModel.emailController,
                          validator: AppValidators.validateEmail,
                        ),
                        TextItem(text: 'Password'),
                        CustomTextFormField(
                          isPassword: true,
                          isObscureText: true,
                          keyboardType: TextInputType.visiblePassword,
                          hintText: 'enter your password',
                          hintStyle: AppStyles.light18HintText,
                          controller: viewModel.passwordController,
                          validator: AppValidators.validatePassword,
                        ),
                        TextItem(text: 'Re-Password'),
                        CustomTextFormField(
                          isPassword: true,
                          isObscureText: true,
                          keyboardType: TextInputType.visiblePassword,
                          hintText: 'enter your re-password',
                          hintStyle: AppStyles.light18HintText,
                          controller: viewModel.rePasswordController,
                          validator: AppValidators.validatePassword,
                        ),
                        CustomElevetedButton(textStyle: AppStyles.semi20Primary,
                            text: 'Sign Up',
                            backgroundColor: AppColors.whiteColor,
                            onPressed: (){
                          viewModel.register();
                            }),
                        SizedBox(height: 15.h,),
                        InkWell(onTap: (){

                        },
                            child: Center(child: TextButton(onPressed: (){
                              Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);

                            },
                                child: Text('already have an account ? Login',style: AppStyles.medium18White,))))
                      ],
                    ),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
