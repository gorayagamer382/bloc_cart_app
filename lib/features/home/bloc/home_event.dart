import 'package:cart_app/features/home/models/product_model.dart';

abstract class HomeEvent {}

class HomeInititalEvent extends HomeEvent {}

class WishlistBtnClickedEvent extends HomeEvent {
  final ProductModel clickedProduct;

  WishlistBtnClickedEvent({required this.clickedProduct});
}

class HomeProductCartBtnClickedEvent extends HomeEvent {
  final ProductModel clickedProduct;

  HomeProductCartBtnClickedEvent({required this.clickedProduct});

}

class HomeWishlistNavigateBtnEvent extends HomeEvent {}

class HomeCartBtnNavEvent extends HomeEvent {}
