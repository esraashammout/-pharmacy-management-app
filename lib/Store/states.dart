import 'package:localizations_test_app/Store/store_model.dart';



abstract class PhermacyStoreStates{}
class PhermacySuccessStoreState extends PhermacyStoreStates{
  StoreModel storeModel;

  PhermacySuccessStoreState(this.storeModel);
}
class PhermacyInitialStoreState extends PhermacyStoreStates{}
class PhermacyErrorStoreState extends PhermacyStoreStates{}