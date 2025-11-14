
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/Search/cubit/states.dart';
import 'package:localizations_test_app/login/cubit/states.dart';
import 'package:localizations_test_app/network/end_points.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import 'package:localizations_test_app/register/register_model.dart';

import '../search_model.dart';

class PhermacySearchCubit extends Cubit<PhermacySearchStates>{
  PhermacySearchCubit():super(PhermacySearchInitialState());
  static PhermacySearchCubit get(context)=>BlocProvider.of(context);
  SearchModel ?searchModel;
  void userSearch({ ///////////////
    required String commercialName,
  })
  {
    emit(PhermacySearchLoadingState());
    DioHelper.postData(//////////
        url: 'search/$commercialName',
        data: { ////////
          'commercialName':commercialName,
        }).then((value){
      //print response data
      print("${value!.data}");
      searchModel=SearchModel.fromJson(value?.data);
      emit(PhermacySearchSuccessState(searchModel!));
    }).catchError((error)
    {
      print(error.toString());
      emit(PhermacySearchErrorState(error.toString()));
    }
    );
  }


}