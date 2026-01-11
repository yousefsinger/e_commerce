import 'package:e_commerce/domain/use_case/login_use_case.dart';
import 'package:e_commerce/domain/use_case/register_use_case.dart';
import 'package:e_commerce/features/ui/auth/login/cubit/login_states.dart';
import 'package:e_commerce/features/ui/auth/register/cubit/register_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class LoginViewModel extends Cubit<LoginStates> {
  TextEditingController emailController = TextEditingController(text: 'youss5ef@gmail.com');
  TextEditingController passwordController = TextEditingController(text: 'Youssef1233@');
  var formKey = GlobalKey<FormState>();
  LoginUseCase loginUseCase;
  LoginViewModel({required this.loginUseCase})
      : super(LoginInitialState());

  void login() async {
    if (formKey.currentState?.validate() == true) {
      emit(LoginLoadingState());
      var either = await loginUseCase.invoke(
          emailController.text,
          passwordController.text,
         );
      either.fold((error) {
        emit(LoginErrorState(failures: error));
      }, (response) {
        emit(LoginSuccessState(responseEntity: response));
      });
    }
  }
}
