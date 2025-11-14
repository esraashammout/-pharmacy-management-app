

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/Favorite/cubit1/cubit.dart';
import 'package:localizations_test_app/browse/addfovoritemodel.dart';
import 'package:localizations_test_app/browse/cubit/states.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';
import 'package:localizations_test_app/storeDrug/cubit/model.dart';
import 'package:localizations_test_app/storeDrug/cubit/state.dart';

import '../../Favorite/model.dart';
import '../../constant.dart';
import '../../network/end_points.dart';
import '../../network/remote/dio_helper.dart';


class PhermacyStoreDrugCubit extends Cubit<PhermacyStoreDrugStates> {
  GlobalKey<State<StatefulWidget>> favorite25CubitKey = GlobalKey();
  PhermacyStoreDrugCubit() : super(PhermacyStoreDrugInitialState());

  static PhermacyStoreDrugCubit get(context) =>
      BlocProvider.of(context);
  StoreDrugModel? storeDrugModel;
  List<DataSroreDrug> cartItems = [];
  void addToCart(DataSroreDrug item){
// قم بإضافة العنصر إلى السلة
    cartItems.add(item);
//   // إطلاق حالة لتحديث واجهة المستخدم
//   emit(PhermacyAddToCartSuccessState());
//   emit(PhermacyAddToCartErrorState());
  }
  void getStoreDrug() {
    DioHelper.getData
      (url: 'storeDrug/$idsss').then((value) {
      storeDrugModel = StoreDrugModel.fromJson(value!.data);
      print(value.data);
      storeDrugModel!.drugs!.data!.forEach((element) {

      });
      emit(PhermacyStoreDrugSuccessState(storeDrugModel!));
    }).catchError((error) {
      print(error.toString());
      emit(PhermacyStoreDrugErrorState(error));
    });
  }
}

