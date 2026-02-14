import 'package:cart_app/features/cart/ui/cart.dart';
import 'package:cart_app/features/home/bloc/home_event.dart';
import 'package:cart_app/features/home/bloc/home_state.dart';
import 'package:cart_app/features/home/ui/product_widget.dart';
import 'package:cart_app/features/wishlist/ui/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/home_bloc.dart';

class HomeGrocery extends StatefulWidget {
  const HomeGrocery({super.key});

  @override
  State<HomeGrocery> createState() => _HomeGroceryState();
}

class _HomeGroceryState extends State<HomeGrocery> {
  @override
  void initState() {
    homeBloc.add(HomeInititalEvent());
    super.initState();
  }

  final HomeBloc homeBloc = HomeBloc();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      bloc: homeBloc,
      builder: (context, state) {
        switch (state.runtimeType) {
          case const (HomeLoadingState):
            return Scaffold(body: Center(child: CircularProgressIndicator()));
          // break;
          case const (HomeLoadingSucessState):
            final sucessState = state as HomeLoadingSucessState;
            return Scaffold(
              appBar: AppBar(
                title: const Text('My Grocery App'),
                centerTitle: true,
                actions: [
                  IconButton(
                    onPressed: () {
                      homeBloc.add(HomeWishlistNavigateBtnEvent());
                    },
                    icon: const Icon(Icons.favorite_border_outlined),
                  ),
                  IconButton(
                    onPressed: () {
                      homeBloc.add(HomeCartBtnNavEvent());
                    },
                    icon: const Icon(Icons.shopping_bag_outlined),
                  ),
                ],
              ),
              body: ListView.builder(
                itemCount: sucessState.products.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: ProductWidget(
                      products: sucessState.products[index],
                      homeBloc: homeBloc,
                    ),
                  );
                },
              ),
            );
          case const (HomeErrorState):
            return Scaffold(body: Center(child: Text('An error has occured')));
          default:
            return SizedBox();
        }
      },
      listener: (context, state) {
        if (state is HomeNavigateToCartState) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Cart()),
          );
        } else if (state is HomeNavigateToWishlistState) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Wishlist()),
          );
        } else if (state is HomeProductAddedToCartActionState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Product added to cart sucessfully')));
        }
         else if (state is HomeProductWhishlistedActionState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Product added to favorites sucessfully')),
          );
        }
      },
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,
    );
  }
}
