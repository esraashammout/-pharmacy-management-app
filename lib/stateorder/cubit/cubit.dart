
import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';
import 'package:localizations_test_app/stateorder/cubit/states.dart';

import '../../constant.dart';
import '../../network/remote/dio_helper.dart';
import '../model.dart';



class OrderCubit extends Cubit<OrderStates> {
  String gg=CashHelper.getData(key: 'token');
  OrderCubit() : super(OrderInitialState());
  static OrderCubit get(context) => BlocProvider.of(context);
  StoreOrderModel? storeOrderModel;
  void getOrder() {
    DioHelper.getData

      (url: 'getOrdersPh',
        token: gg
    )
        .then((value) {
      storeOrderModel = StoreOrderModel.fromJson(value!.data);
      emit(OrderSuccessState(storeOrderModel!));
    }).catchError((error) {
      print(error.toString());
      emit(OrderErrorState(error));
    },
    );
  }
}
