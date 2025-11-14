import '../Favorite/cubit1/states.dart';
import '../browse/browse_model.dart';
import 'drug_model.dart';


abstract class PhermacyDrugStates{}
class PhermacySuccessDrugState extends PhermacyDrugStates{
  DrugModel drugModel;

  PhermacySuccessDrugState(this.drugModel);
}
class PhermacyInitialDrugState extends PhermacyDrugStates{}
class PhermacyErrorDrugState extends PhermacyDrugStates{}
// class ChangButtonState extends PhermacyDrugStates{
// }
// class PhermacySuccessFavoriteState extends PhermacyDrugStates{}
// class PhermacyErrorFavoriteState extends PhermacyDrugStates{}
// class PhermacySuccessGetFavoriteState extends PhermacyDrugStates{
//   FavoriteModel favoriteModel;
//
//   PhermacySuccessGetFavoriteState(this.favoriteModel);
// }
// class PhermacyErrorGetFavoriteState extends PhermacyDrugStates{}