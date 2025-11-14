

import '../../Favorite/model.dart';
import '../browsedrugModel.dart';
abstract class PhermacyBrowseDrugStates{}
class PhermacyBrowseDrugInitialState extends PhermacyBrowseDrugStates{}
class PhermacyBrowseDrugLoadingState extends PhermacyBrowseDrugStates{}
class PhermacyBrowseDrugSuccessState extends PhermacyBrowseDrugStates{
  final BrowesDrugModel browseDrugModel;
  PhermacyBrowseDrugSuccessState(this.browseDrugModel);
}
class PhermacyBrowesDrugErrorState extends PhermacyBrowseDrugStates{
  final String error;
  PhermacyBrowesDrugErrorState(this.error);
}
class PhermacyFavoriteSuccessState extends PhermacyBrowseDrugStates{
}
class PhermacyFavoriteErrorState extends PhermacyBrowseDrugStates{}
class PhermacyAddToCartSuccessState extends PhermacyBrowseDrugStates{}
class PhermacyAddToCartErrorState extends PhermacyBrowseDrugStates{
}
class PhermacyErrorFavorite2State extends PhermacyBrowseDrugStates{}
class PhermacySuccessFavorite2State extends PhermacyBrowseDrugStates{
  Add2Model add2model;

  PhermacySuccessFavorite2State(this.add2model);
}

