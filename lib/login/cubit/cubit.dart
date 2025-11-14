
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/login/cubit/states.dart';
import 'package:localizations_test_app/network/end_points.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import '../login_model.dart';
class PhermacyLoginCubit extends Cubit<PhermacyLoginStates>{
  PhermacyLoginCubit():super(PhermacyLoginInitialState());
  static PhermacyLoginCubit get(context)=>BlocProvider.of(context);
  PhermacyLoginModel ?loginModel;
  void userLogin({
    required String email,
    required String mobile,
    required String password,
  })
  {
    emit(PhermacyLoginLoadingState());
    DioHelper.postData(
        url: LOGIN,
        data: {
          'email':email,
          'mobile':mobile,
          'password':password,
        }).then((value){
          //print response data
      print("${value!.data}");
      loginModel=PhermacyLoginModel.fromJson(value?.data);
      emit(PhermacyLoginSuccessState(loginModel!));
    }).catchError((error)
    {
      print(error.toString());
      emit(PhermacyLoginErrorState(error.toString()));
    }
    );
  }
IconData suffix= Icons.visibility_outlined;
  bool isPasswar=true;
  void changePasswardVisibility(){
    isPasswar=!isPasswar;
    suffix=isPasswar?Icons.visibility_outlined:Icons.visibility_off_outlined;
emit(PhermacyChangePasswordVisibilityState());
  }

}