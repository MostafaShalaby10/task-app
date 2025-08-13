import 'package:chat_app/features/auth/data/model/auth_request_model.dart';
import 'package:chat_app/features/edit_data/domain/use_case/update_data_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../core/manager/file_manager_cubit/file_manager_cubit.dart';

part 'update_data_state.dart';

class UpdateDataCubit extends Cubit<UpdateDataState> {
  UpdateDataCubit(this.updateDataUseCase) : super(UpdateDataInitial());
  UpdateDataUseCase updateDataUseCase;

  updateData(context, AuthRequestModel requestModel) async {
    emit(LoadingUpdateData());
    if (BlocProvider.of<FileManagerCubit>(context).profileImage != null) {
      await BlocProvider.of<FileManagerCubit>(context).uploadProfileImage();
      final imageUrl = BlocProvider.of<FileManagerCubit>(context).profileURL;
      requestModel = requestModel.copyWith(image: imageUrl);
    }

    updateDataUseCase
        .updateUserData(requestModel)
        .then((value) {
          emit(SuccessUpdateData());
        })
        .catchError((error) {
          emit(ErrorUpdateData(error.toString()));
        });
  }
}
