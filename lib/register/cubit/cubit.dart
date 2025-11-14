
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/login/cubit/states.dart';
import 'package:localizations_test_app/network/end_points.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import 'package:localizations_test_app/register/cubit/states.dart';
import '../register_model.dart';
class PhermacyRegisterCubit extends Cubit<PhermacyRegisterStates>{
  PhermacyRegisterCubit():super(PhermacyRegisterInitialState());
  static PhermacyRegisterCubit get(context)=>BlocProvider.of(context);
  PhermacyRegisterModel ?registerModel;
  void userRegister({
    required String email,
    required String mobile,
    required String password,
  })
  {
    emit(PhermacyRegisterLoadingState());
    DioHelper.postData(
        url: REGISTER,
        data: {
          'email':email,
          'mobile':mobile,
          'password':password,
        }).then((value){
      //print response data
      print("${value!.data}");
      registerModel=PhermacyRegisterModel.fromJson(value?.data);
      emit(PhermacyRegisterSuccessState(registerModel!));
    }).catchError((error)
    {
      print(error.toString());
      emit(PhermacyRegisterErrorState(error.toString()));
    }
    );
  }
  IconData suffix= Icons.visibility_outlined;
  bool isPasswar=true;
  void changePasswardVisibility(){
    isPasswar=!isPasswar;
    suffix=isPasswar?Icons.visibility_outlined:Icons.visibility_off_outlined;
    emit(PhermacyChangePasswordRegisterVisibilityState());
  }

}