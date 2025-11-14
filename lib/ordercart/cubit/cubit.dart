
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/login/cubit/states.dart';
import 'package:localizations_test_app/network/end_points.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import 'package:localizations_test_app/ordercart/cubit/states.dart';
import 'package:localizations_test_app/ordercart/request.dart';

import '../model.dart';

class PhermacyOrderCubit extends Cubit<PhermacyOrderStates>{
  PhermacyOrderCubit():super(PhermacyOrderInitialState());
  static PhermacyOrderCubit get(context)=>BlocProvider.of(context);
  PhermacyOrderModel ?orderModel;

  void userOrder({
    required String email,
    required String mobile,
    required String password,
  })

  {
    emit(PhermacyOrderLoadingState());
    DioHelper.postData(
        url: LOGIN,
        data: {
          'email':email,
          'mobile':mobile,
          'password':password,
        }).then((value){
      //print response data
      print("${value!.data}");
      orderModel=PhermacyOrderModel.fromJson(value?.data);
      emit(PhermacyOrderSuccessState(orderModel!));
    }).catchError((error)
    {
      print(error.toString());
      emit(PhermacyOrderErrorState(error.toString()));
    }
    );
  }


}