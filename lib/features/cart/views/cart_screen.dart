import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../checkout/views/checkout_screen.dart';
import '../viewmodels/cart_cubit.dart';
import '../viewmodels/cart_state.dart';
import '../widgets/cart_checkout_button.dart';
import '../widgets/cart_empty_state.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/cart_summary_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartCubit(),
      child: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.backgroundDark,
            appBar: AppBar(
              title: const Text('Shopping Cart'),
              elevation: 0,
              backgroundColor: AppColors.surfaceDark,
              foregroundColor: AppColors.textPrimaryDark,
            ),
            body: SafeArea(
              child: state.items.isEmpty
                  ? CartEmptyState(onContinueShopping: () => Navigator.pop(context))
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      children: [
                        ...state.items.map((item) => CartItemCard(
                              item: item,
                              onIncrement: () => context.read<CartCubit>().incrementQuantity(item.product.id),
                              onDecrement: () => context.read<CartCubit>().decrementQuantity(item.product.id),
                              onRemove: () => context.read<CartCubit>().removeItem(item.product.id),
                            )),
                        const SizedBox(height: 24),
                        CartSummaryCard(state: state),
                        const SizedBox(height: 20),
                        CartCheckoutButton(
                          enabled: state.items.isNotEmpty,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                            );
                          },
                        ),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}
