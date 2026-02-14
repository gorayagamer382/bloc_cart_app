import 'package:cart_app/features/wishlist/bloc/wishlist_event.dart';
import 'package:cart_app/features/wishlist/bloc/wishlist_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistInitial());
}
