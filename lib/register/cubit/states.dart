

import '../register_model.dart';

abstract class PhermacyRegisterStates{}
class PhermacyRegisterInitialState extends PhermacyRegisterStates{}
class PhermacyRegisterLoadingState extends PhermacyRegisterStates{}
class PhermacyRegisterSuccessState extends PhermacyRegisterStates{
  final PhermacyRegisterModel registerModel;
  PhermacyRegisterSuccessState(this.registerModel);
}
class PhermacyRegisterErrorState extends PhermacyRegisterStates{
  final String error;
  PhermacyRegisterErrorState(this.error);
}
class PhermacyChangePasswordRegisterVisibilityState extends PhermacyRegisterStates{}