

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/Favorite/cubit1/cubit.dart';
import 'package:localizations_test_app/browse/addfovoritemodel.dart';
import 'package:localizations_test_app/browse/cubit/states.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';

import '../../Favorite/model.dart';
import '../../constant.dart';
import '../../network/end_points.dart';
import '../../network/remote/dio_helper.dart';
import '../browse_model.dart';
import '../browsedrugModel.dart';

class PhermacyBrowseDrugCubit extends Cubit<PhermacyBrowseDrugStates> {
  GlobalKey<State<StatefulWidget>> favorite2CubitKey = GlobalKey();
  PhermacyBrowseDrugCubit() : super(PhermacyBrowseDrugInitialState());

  static PhermacyBrowseDrugCubit get(context) =>
      BlocProvider.of(context);
  BrowesDrugModel? browseDrugModel;
  Map<int,int>favorites={};
  List<DataDrug> cartItems = [];
void addToCart(DataDrug item){
// قم بإضافة العنصر إلى السلة
  cartItems.add(item);
//   // إطلاق حالة لتحديث واجهة المستخدم
//   emit(PhermacyAddToCartSuccessState());
//   emit(PhermacyAddToCartErrorState());
}
  void getBrowseDrug() {
      DioHelper.getData(url: 'show/$id').then((value) {
        browseDrugModel = BrowesDrugModel.fromJson(value!.data);
        print(value.data);
        browseDrugModel!.store!.data!.forEach((element) {
     favorites.addAll({
       element.id!:element.isfavorite!,
     });
        });
        print(favorites.toString());
        emit(PhermacyBrowseDrugSuccessState(browseDrugModel!));
      }).catchError((error) {
        print(error.toString());
        emit(PhermacyBrowesDrugErrorState(error));
      });

  }
String test=CashHelper.getData(key: 'token');
  AddFavoriteModel?addFavoriteModel;
  void changeFavorite(int drugsId,context){
    if(favorites[drugsId]==1){
      favorites[drugsId]==0;
    }
    else if(favorites[drugsId]==0){
      favorites[drugsId]==1;
    }
  // emit(PhermacyFavoriteSuccessState());

    DioHelper.postData(
        url: 'insert/$drugsId',
        token:test,
        data: {
          'drugs_Id':drugsId
        }
    ).then((value) {
      addFavoriteModel=AddFavoriteModel.fromJson(value!.data);
      print(value.data);

     // emit(PhermacyFavoriteSuccessState());

    }).catchError((error) {
      print(error.toString());
      emit(PhermacyFavoriteErrorState());
    });
  }
  Add2Model? add2model;
  String tttt=CashHelper.getData(key: 'token');
  void getFavorite() {
    DioHelper.getData(url: 'getfav',
        token:tttt).then((value) {
      add2model = Add2Model.fromJson(value!.data);
      print(value.data);
      emit(PhermacySuccessFavorite2State(add2model!));
    }).catchError((error) {
      print(error.toString());
      print('hee');
      emit(PhermacyErrorFavorite2State());
    },
    );
  }

//   FavoriteModel ?favoriteModel;
//   void getFavorite(){
//     DioHelper.getData
//       (url: 'getfav',
//     token: token,
//     )
//         .then((value) {
// favoriteModel=FavoriteModel.fromJson(value!.data);
// print(value.data.toString());
// emit(PhermacySuccessGetFavoriteState(favoriteModel!));
//     }).catchError((error){
//         print(error.toString());
//         emit(PhermacyErrorGetFavoriteState());
//        });
//   }

}

