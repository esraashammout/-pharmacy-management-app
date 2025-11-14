


import 'model.dart';

abstract class PhermacyStoreDrugStates{}
class PhermacyStoreDrugInitialState extends PhermacyStoreDrugStates{}
class PhermacyStoreDrugLoadingState extends PhermacyStoreDrugStates{}
class PhermacyStoreDrugSuccessState extends PhermacyStoreDrugStates{
  final StoreDrugModel storeDrugModel;
  PhermacyStoreDrugSuccessState(this.storeDrugModel);
}
class PhermacyStoreDrugErrorState extends PhermacyStoreDrugStates{
  final String error;
  PhermacyStoreDrugErrorState(this.error);
}

