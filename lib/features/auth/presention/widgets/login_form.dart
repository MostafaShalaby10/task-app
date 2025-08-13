import 'package:chat_app/features/auth/presention/manager/login/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/form_field/email_form_field.dart';
import '../../../../core/widgets/form_field/password_form_field.dart';
import '../../../home/presention/pages/home_page.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
            (route) => false,
          );
        } else if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors().errorColor,
            ),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EmailFormField(controller: emailController),
              const SizedBox(height: 20),
              PasswordFormField(controller: passwordController),
              const SizedBox(height: 20),
             state is! LoginLoading? CustomButton(
                function: () {
                  if (formKey.currentState!.validate()) {
                    context.read<LoginCubit>().login(
                      email: emailController.text,
                      password: passwordController.text,
                    );
                  }
                },
                text: "Login",
              ):const Center(child: CircularProgressIndicator()),
            ],
          ),
        );
      },
    );
  }
}
