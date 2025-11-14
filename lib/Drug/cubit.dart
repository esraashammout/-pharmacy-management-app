import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:localizations_test_app/Drug/state.dart';
import 'package:localizations_test_app/browse/browse_model.dart';
import 'package:localizations_test_app/network/end_points.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';


import '../constant.dart';
import 'drug_model.dart';


class PhermacyDrugCubit extends Cubit<PhermacyDrugStates> {
  PhermacyDrugCubit() :super(PhermacyInitialDrugState());
  static PhermacyDrugCubit get(context) => BlocProvider.of(context);
  DrugModel? drugModel;
  void getDrug() {
    DioHelper.getData(url: GETDRUG).then((value) {
      drugModel = DrugModel.fromJson(value!.data);
      emit(PhermacySuccessDrugState(drugModel!));
    }).catchError((error) {
      print(error.toString());
      emit(PhermacyErrorDrugState());
    },
    );
  }


}