

import '../search_model.dart';

abstract class PhermacySearchStates{}
class PhermacySearchInitialState extends PhermacySearchStates{}
class PhermacySearchLoadingState extends PhermacySearchStates{}
class PhermacySearchSuccessState extends PhermacySearchStates{
  final SearchModel searchModel;
  PhermacySearchSuccessState(this.searchModel);
}
class PhermacySearchErrorState extends PhermacySearchStates{
  final String error;
  PhermacySearchErrorState(this.error);
}
