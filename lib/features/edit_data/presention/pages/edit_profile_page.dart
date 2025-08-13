import 'package:chat_app/core/service/di.dart';
import 'package:chat_app/core/utils/app_colors.dart';
import 'package:chat_app/core/widgets/custom_button.dart';
import 'package:chat_app/core/widgets/custom_text_widget.dart';
import 'package:chat_app/core/widgets/form_field/name_form_field.dart';
import 'package:chat_app/features/auth/data/model/auth_request_model.dart';
import 'package:chat_app/features/home/presention/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/manager/file_manager_cubit/file_manager_cubit.dart';
import '../../../../core/widgets/form_field/phone_form_field.dart';
import '../manager/update_data_cubit/update_data_cubit.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key, required this.user});
  final AuthRequestModel user;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  @override
  void initState() {
    super.initState();
    _nameController.text = widget.user.name!;
    _phoneController.text = widget.user.phone!;
    _bioController.text = widget.user.bio!;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<UpdateDataCubit>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Edit Profile')),
        body: Padding(
          padding: EdgeInsets.only(
            left: 12.w,
            right: 12.w,
            top: 20.h,
            bottom: 12.h,
          ),
          child: BlocConsumer<UpdateDataCubit, UpdateDataState>(
            listener: (context, state) {
              if (state is SuccessUpdateData) {
                _nameController.clear();
                _phoneController.clear();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (c) => const HomePage()),
                  (route) => false,
                );
              } else if (state is ErrorUpdateData) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: CustomTextWidget(text: state.error),
                    backgroundColor: AppColors().errorColor,
                  ),
                );
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    InkWell(
                      onTap: () =>
                          context.read<FileManagerCubit>().getPhotoFormDevice(),
                      child:
                          widget.user.image == null &&
                              context.watch<FileManagerCubit>().profileImage ==
                                  null
                          ? Container(
                              width: 100.w,
                              height: 100.h,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                shape: BoxShape.circle,
                              ),

                              child: Icon(
                                Icons.person,
                                size: 50.r,
                                color: Colors.white,
                              ),
                            )
                          : Stack(
                              alignment: Alignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(100.r),
                                  child:
                                      context
                                              .watch<FileManagerCubit>()
                                              .profileImage !=
                                          null
                                      ? Image.file(
                                          width: 100.w,
                                          height: 100.h,
                                          context
                                              .read<FileManagerCubit>()
                                              .profileImage!,
                                          fit: BoxFit.cover,
                                        )
                                      : Image.network(
                                          widget.user.image!,
                                          width: 100.w,
                                          height: 100.h,
                                          fit: BoxFit.cover,
                                        ),
                                ),
                                Icon(
                                  Icons.camera_alt,
                                  size: 30.r,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                    ),
                    20.verticalSpace,
                    NameFormField(controller: _nameController),
                    20.verticalSpace,
                    NameFormField(controller: _bioController),
                    20.verticalSpace,
                    PhoneFormField(controller: _phoneController),
                    20.verticalSpace,
                    state is! LoadingUpdateData
                        ? CustomButton(
                            function: () {
                              context.read<UpdateDataCubit>().updateData(
                                context,
                                AuthRequestModel(
                                  name: _nameController.text,
                                  phone: _phoneController.text,
                                  bio: _bioController.text,
                                ),
                              );
                            },
                            text: "Update",
                          )
                        : const CircularProgressIndicator(),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
