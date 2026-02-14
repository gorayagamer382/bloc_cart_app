import 'dart:async';

import 'package:cart_app/data/cart_items.dart';
import 'package:cart_app/data/wishlist_items.dart';
import 'package:cart_app/features/home/models/product_model.dart';
import 'package:cart_app/grocery/grocery_data.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    // 1.
    on<WishlistBtnClickedEvent>(wishlistBtnClickedEvent);
    // 2.
    on<HomeProductCartBtnClickedEvent>(homeProductCartBtnClickedEvent);
    // 3.
    on<HomeWishlistNavigateBtnEvent>(homeWishlistNavigateBtnEvent);
    // 4.
    on<HomeCartBtnNavEvent>(homeCartBtnNavEvent);
    // 5 (initial event)
    on<HomeInititalEvent>(homeInititalEvent);
  }

  FutureOr<void> wishlistBtnClickedEvent(
    WishlistBtnClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    debugPrint('Whishlist btn tapped');
    wishlistItems.add(event.clickedProduct);
    emit(HomeProductWhishlistedActionState());
  }

  FutureOr<void> homeProductCartBtnClickedEvent(
    HomeProductCartBtnClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    debugPrint('Cart btn tapped');
    cartItems.add(event.clickedProduct);
    emit(HomeProductAddedToCartActionState());
  }

  FutureOr<void> homeWishlistNavigateBtnEvent(
    HomeWishlistNavigateBtnEvent event,
    Emitter<HomeState> emit,
  ) {
    debugPrint('Whishlist navigate tapped');
    emit(HomeNavigateToWishlistState());
  }

  FutureOr<void> homeCartBtnNavEvent(
    HomeCartBtnNavEvent event,
    Emitter<HomeState> emit,
  ) {
    debugPrint('Cart navigate tapped');
    emit(HomeNavigateToCartState());
  }

  FutureOr<void> homeInititalEvent(
    HomeInititalEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    Future.delayed(Duration(seconds: 3));
    emit(
      HomeLoadingSucessState(
        products: GroceryData.groceryProducts
            .map(
              (e) => ProductModel(
                id: e['id'],
                name: e['name'],
                description: e['description'],
                imageUrl: e['imageUrl'],
                price: e['price'],
              ),
            )
            .toList(),
      ),
    );
  }
}
