import 'package:cart_app/features/cart/bloc/cart_bloc.dart';
import 'package:cart_app/features/cart/bloc/cart_event.dart';
import 'package:flutter/material.dart';

import '../../home/models/product_model.dart';

class CartWidget extends StatelessWidget {
  final ProductModel products;
  final CartBloc cartBloc;
  const CartWidget({super.key, required this.products, required this.cartBloc});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.amber,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(products.imageUrl),
                    radius: 30,
                  ),  
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(products.name),  
                      SizedBox(width: 150, child: Text(products.description)),
                      Text('\$${products.price.toString()}'),
                    ],
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      // homeBloc!.add(
                      //   WishlistBtnClickedEvent(clickedProduct: products),
                      // );
                    },
                    icon: const Icon(Icons.favorite_border_outlined),
                  ),
                  IconButton(
                    onPressed: () {
                      cartBloc.add(RemoveFromCartEvent(removedProducts: products));
                    },
                    icon: const Icon(Icons.shopping_bag),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
