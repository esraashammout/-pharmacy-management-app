import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/browse/browse_model.dart';
import 'package:localizations_test_app/network/end_points.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import 'package:localizations_test_app/notification1/cubit/state.dart';
import 'package:localizations_test_app/notification1/model.dart';
import 'package:localizations_test_app/phermacy/states.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';

class PhermacyNotyCubit extends Cubit<PhermacyNotyStates> {
  PhermacyNotyCubit() :super(PhermacyInitialNotyState());
  static PhermacyNotyCubit get(context) => BlocProvider.of(context);
  NotyDrugModel? notyDrugModel;
  String yy=CashHelper.getData(key:'token');
  void getNoty(){
    DioHelper.getData(url: 'getNotification',
    token: yy
    ).then((value){
      notyDrugModel=NotyDrugModel.fromJson(value!.data);
      print(value.data);
      emit(PhermacySuccessNotyState(notyDrugModel!));
    }).catchError((error){
      print(error.toString());
      emit(PhermacyErrorNotyState());
    },
    );
  }

}