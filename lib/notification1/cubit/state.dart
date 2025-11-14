import 'package:localizations_test_app/notification1/model.dart';


abstract class PhermacyNotyStates{}
class PhermacySuccessNotyState extends PhermacyNotyStates{
  NotyDrugModel notyDrugModel;

  PhermacySuccessNotyState(this.notyDrugModel);
}
class PhermacyInitialNotyState extends PhermacyNotyStates{}
class PhermacyErrorNotyState extends PhermacyNotyStates{}