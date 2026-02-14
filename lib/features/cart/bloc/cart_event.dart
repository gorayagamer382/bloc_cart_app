import 'package:cart_app/features/home/models/product_model.dart';

abstract class CartEvent {}

class CartInitialEvent extends CartEvent {}

class RemoveFromCartEvent extends CartEvent {
  final ProductModel removedProducts;

  RemoveFromCartEvent({required this.removedProducts});
}
