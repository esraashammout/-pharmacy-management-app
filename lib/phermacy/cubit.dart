import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/browse/browse_model.dart';
import 'package:localizations_test_app/network/end_points.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import 'package:localizations_test_app/phermacy/states.dart';

class PhermacyCubit extends Cubit<PhermacyStates> {
  PhermacyCubit() :super(PhermacyInitialState());
  static PhermacyCubit get(context) => BlocProvider.of(context);
   BrowseModel? browseModel;
  void getBrowse(){
    DioHelper.getData(url: GETCLASS).then((value){
      browseModel=BrowseModel.fromJson(value!.data);
      print(value.data);
      emit(PhermacySuccessBrowseState(browseModel!));
    }).catchError((error){
      print(error.toString());
      emit(PhermacyErrorBrowseState());
    },
    );
}

}