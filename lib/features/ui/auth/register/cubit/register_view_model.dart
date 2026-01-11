import 'package:e_commerce/domain/use_case/register_use_case.dart';
import 'package:e_commerce/features/ui/auth/register/cubit/register_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class RegisterViewModel extends Cubit<RegisterStates> {
  TextEditingController fullNameController = TextEditingController(text: 'GoOo');
  TextEditingController phoneController = TextEditingController(text: '01154099777');
  TextEditingController emailController = TextEditingController(text: 'youssef@gmail.com');
  TextEditingController passwordController = TextEditingController(text: 'Youssef123@');
  TextEditingController rePasswordController = TextEditingController(text: 'Youssef123@');
  var formKey = GlobalKey<FormState>();
  RegisterUseCase registerUseCase;
  RegisterViewModel({required this.registerUseCase})
      : super(RegisterInitialState());

  void register() async {
    if (formKey.currentState?.validate() == true) {
      emit(RegisterLoadingState());
      var either = await registerUseCase.invoke(
          fullNameController.text,
          emailController.text,
          passwordController.text,
          rePasswordController.text,
          phoneController.text);
      either.fold((error) {
        emit(RegisterErrorState(failures: error));
      }, (response) {
        emit(RegisterSuccessState(responseEntity: response));
      });
    }
  }
}
