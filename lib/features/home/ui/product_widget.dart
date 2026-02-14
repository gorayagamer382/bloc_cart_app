import 'package:cart_app/features/home/bloc/home_event.dart';
import 'package:cart_app/features/home/models/product_model.dart';
import 'package:flutter/material.dart';

import '../bloc/home_bloc.dart';

class ProductWidget extends StatelessWidget {
  final ProductModel products;
  final HomeBloc homeBloc;
  const ProductWidget({
    super.key,
    required this.products,
    required this.homeBloc,
  });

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
                      homeBloc.add(
                        WishlistBtnClickedEvent(clickedProduct: products),
                      );
                    },
                    icon: const Icon(Icons.favorite_border_outlined),
                  ),
                  IconButton(
                    onPressed: () {
                      homeBloc.add(
                        HomeProductCartBtnClickedEvent(
                          clickedProduct: products,
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_bag_outlined),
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
