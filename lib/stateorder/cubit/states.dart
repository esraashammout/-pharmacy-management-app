import '../model.dart';


abstract class OrderStates{}
class OrderInitialState extends OrderStates{}
class OrderLoadingState extends OrderStates{}
class OrderSuccessState extends OrderStates{
  final StoreOrderModel storeOrderModel;
  OrderSuccessState(this.storeOrderModel);
}
class OrderErrorState extends OrderStates{
  final String error;
  OrderErrorState(this.error);
}
