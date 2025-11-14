import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/Store/states.dart';
import 'package:localizations_test_app/Store/store_model.dart';
import 'package:localizations_test_app/network/end_points.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import 'package:localizations_test_app/phermacy/states.dart';

class PhermacyStoreCubit extends Cubit<PhermacyStoreStates> {
  PhermacyStoreCubit() :super(PhermacyInitialStoreState());
  static PhermacyStoreCubit get(context) => BlocProvider.of(context);
  StoreModel? storeModel;
  void getStore(){
    DioHelper.getData(url: GETSTOREHOME).then((value){
      storeModel=StoreModel.fromJson(value!.data);
      print(value.data);
      emit(PhermacySuccessStoreState(storeModel!));
    }).catchError((error){
      print(error.toString());
      emit(PhermacyErrorStoreState());
    },
    );
  }

}