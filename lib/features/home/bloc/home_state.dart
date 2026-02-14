import 'package:cart_app/features/home/models/product_model.dart';

abstract class HomeState {}


abstract class HomeActionState extends HomeState {}

class HomeInitial extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeLoadingSucessState extends HomeState {
  final List<ProductModel> products;

  HomeLoadingSucessState({required this.products});
}

class HomeErrorState extends HomeState {}

class HomeNavigateToWishlistState extends HomeActionState {}

class HomeNavigateToCartState extends HomeActionState {}


class HomeProductWhishlistedActionState extends HomeActionState {}

class HomeProductAddedToCartActionState extends HomeActionState {}


