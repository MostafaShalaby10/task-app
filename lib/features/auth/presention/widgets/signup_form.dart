import 'package:chat_app/core/utils/app_colors.dart';
import 'package:chat_app/core/widgets/custom_button.dart';
import 'package:chat_app/core/widgets/form_field/name_form_field.dart';
import 'package:chat_app/features/auth/data/model/auth_request_model.dart';
import 'package:chat_app/features/auth/presention/manager/signup/signup_cubit.dart';
import 'package:chat_app/features/home/presention/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/manager/file_manager_cubit/file_manager_cubit.dart';
import '../../../../core/widgets/form_field/email_form_field.dart';
import '../../../../core/widgets/form_field/password_form_field.dart';
import '../../../../core/widgets/form_field/phone_form_field.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    return BlocConsumer<SignupCubit, SignupState>(
      listener: (context, state) {
        if (state is SignupSuccess) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
            (route) => false,
          );
          nameController.clear();
          phoneController.clear();
          emailController.clear();
          passwordController.clear();
          confirmPasswordController.clear();
        } else if (state is SignupFailure) {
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
            children: [
              InkWell(
                onTap: () =>
                    context.read<FileManagerCubit>().getPhotoFormDevice(),
                child: Container(
                  width: 100.w,
                  height: 100.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    shape: BoxShape.circle,
                  ),
                  child: context.watch<FileManagerCubit>().profileImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: Image.file(
                            context.read<FileManagerCubit>().profileImage!,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Icon(Icons.person, size: 50),
                ),
              ),
              const SizedBox(height: 20),
              NameFormField(controller: nameController),
              const SizedBox(height: 20),
              PhoneFormField(controller: phoneController),
              const SizedBox(height: 20),
              EmailFormField(controller: emailController),
              const SizedBox(height: 20),
              PasswordFormField(controller: passwordController),
              const SizedBox(height: 20),
              PasswordFormField(controller: confirmPasswordController),
              const SizedBox(height: 20),
              state is! SignupLoading
                  ? CustomButton(
                      function: () {
                        if (formKey.currentState!.validate()) {
                          // Perform signup
                          if (confirmPasswordController.text ==
                              passwordController.text) {
                            context.read<SignupCubit>().signup(context ,
                              requestModel: AuthRequestModel(
                                email: emailController.text,
                                password: passwordController.text,
                                name: nameController.text,
                                phone: phoneController.text,
                                
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                               SnackBar(
                                content: const Text('Passwords do not match'),
                                backgroundColor: AppColors().errorColor,
                              ),
                            );
                          }
                        }
                      },
                      text: 'Sign Up',
                    )
                  : const Center(
                      child: CircularProgressIndicator(
                        // color: AppColors.primaryColor,
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}
