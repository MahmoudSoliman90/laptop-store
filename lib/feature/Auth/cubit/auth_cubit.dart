import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';

import '../data/data_auth.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  static AuthCubit get(context) => BlocProvider.of(context);
  AuthData authData = AuthData();
  ImagePicker imagePicker = ImagePicker();
  File? fileimage;
  addPhoto() async {
    final image = await imagePicker.pickImage(source: ImageSource.gallery);
    fileimage=File(image!.path);
// bytes=fileimage!.readAsBytesSync();
// UserImage=base64Encode(bytes!);
    emit(AuthSelectImage());
  }


  loginCubit({required String email, required String password}) async {
    emit(AutLoginLLoadingState());

    var data = await AuthData.loginData(email: email, password: password);

    emit(AuthLoginSuccessState(data: data));
  }

  registerCubit({
    required String name,
    required String email,
    required String password,
    required String gender,
    required String phone,
    required String nationalId,
  }) async{
    emit(AutLoginLLoadingState());
    var data = await AuthData.regestereData(
      name: name,
      email: email,
      password: password,
      gender: gender,
      phone: phone,
      nationalId: nationalId,
    );
    emit(AuthRegisterSuccessState(data: data));
  }
}
