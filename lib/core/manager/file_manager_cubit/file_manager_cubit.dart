import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:chat_app/core/service/firebase_service.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';

part 'file_manager_state.dart';

class FileManagerCubit extends Cubit<FileManagerState> {
  FileManagerCubit() : super(FileManagerInitial());

  File? profileImage;
  String? profileURL;

  Future getPhotoFormDevice() async {
    final profilePhoto = await ImagePicker().pickImage(
      source: ImageSource.camera,
    );
    if (profilePhoto != null) {
      profileImage = File(profilePhoto.path);
      emit(SuccessGetProfileImageState());
    } else {
      print("There is no image");
      emit(ErrorGetProfileImageState());
    }
  }

  Future uploadProfileImage() async {
    // profileFlag = true ;
    emit(LoadingUploadProfileImageState());
    if (profileImage == null) {
      emit(ErrorUploadProfileImageState());
      return;
    }
    await FirebaseStorage.instance
        .ref()
        ///${Uri.file(profileImage!.path).pathSegments.last}
        .child("Users/${FirebaseService().auth.currentUser!.uid}")
        .putFile(profileImage!)
        .then((value)async {
       
        profileURL = await value.ref.getDownloadURL();
        print("Profile URL is : $profileURL");
        emit(SuccessUploadProfileImageState());
        })
        .catchError((error) {
          print(error.toString());
          emit(ErrorUploadProfileImageState());
        });
  }
}
