
import '../login_model.dart';

abstract class PhermacyLoginStates{}
class PhermacyLoginInitialState extends PhermacyLoginStates{}
class PhermacyLoginLoadingState extends PhermacyLoginStates{}
class PhermacyLoginSuccessState extends PhermacyLoginStates{
  final PhermacyLoginModel loginModel;
  PhermacyLoginSuccessState(this.loginModel);
}
class PhermacyLoginErrorState extends PhermacyLoginStates{
  final String error;
  PhermacyLoginErrorState(this.error);
}
class PhermacyChangePasswordVisibilityState extends PhermacyLoginStates{}