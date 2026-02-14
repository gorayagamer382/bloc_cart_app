import 'package:cart_app/features/cart/bloc/cart_event.dart';
import 'package:cart_app/features/cart/bloc/cart_state.dart';
import 'package:cart_app/features/cart/ui/cart_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/cart_bloc.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final CartBloc cartBloc = CartBloc();
  @override
  void initState() {
    cartBloc.add(CartInitialEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart')),
      body: BlocConsumer(
        bloc: cartBloc,
        listenWhen: (previous, current) => current is CartActionState,
        buildWhen: (previous, current) => current is! CartActionState,
        builder: (BuildContext context, state) {
          switch (state.runtimeType) {
            case const (CartSucessState):
              final sucessState = state as CartSucessState;
              return ListView.builder(
                itemCount: sucessState.cartItems.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: CartWidget(
                      products: sucessState.cartItems[index],
                      cartBloc: cartBloc,
                    ),
                  );
                },
              );
          }
          return Container();
        },
        listener: (BuildContext context, state) {},
      ),
    );
  }
}
