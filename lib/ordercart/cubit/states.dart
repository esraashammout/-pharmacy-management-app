

import '../model.dart';

abstract class PhermacyOrderStates{}
class PhermacyOrderInitialState extends PhermacyOrderStates{}
class PhermacyOrderLoadingState extends PhermacyOrderStates{}
class PhermacyOrderSuccessState extends PhermacyOrderStates{
  final PhermacyOrderModel orderModel;
  PhermacyOrderSuccessState(this.orderModel);
}
class PhermacyOrderErrorState extends PhermacyOrderStates{
  final String error;
  PhermacyOrderErrorState(this.error);
}
