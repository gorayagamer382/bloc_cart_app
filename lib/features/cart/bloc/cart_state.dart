import 'package:cart_app/features/home/models/product_model.dart';

abstract class CartState {}

abstract class CartActionState extends CartState {}

class CartInitial extends CartState {}

class CartSucessState extends CartState {
  final List<ProductModel> cartItems;

  CartSucessState({required this.cartItems});

}
