import '../browse/browse_model.dart';

abstract class PhermacyStates{}
class PhermacySuccessBrowseState extends PhermacyStates{
  BrowseModel browseModel;

  PhermacySuccessBrowseState(this.browseModel);
}
class PhermacyInitialState extends PhermacyStates{}
class PhermacyErrorBrowseState extends PhermacyStates{}