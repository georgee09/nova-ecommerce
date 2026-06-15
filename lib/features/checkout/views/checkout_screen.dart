import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../services/checkout_service.dart';
import '../viewmodels/checkout_cubit.dart';
import '../viewmodels/checkout_state.dart';
import '../widgets/checkout_action_button.dart';
import '../widgets/checkout_address_card.dart';
import '../widgets/checkout_confirmation_card.dart';
import '../widgets/checkout_order_item.dart';
import '../widgets/checkout_payment_tile.dart';
import '../widgets/checkout_price_row.dart';
import '../widgets/checkout_section_title.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CheckoutCubit(),
      child: BlocConsumer<CheckoutCubit, CheckoutState>(
        listener: (context, state) {
          if (state.orderPlaced) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Order placed successfully!'),
                duration: Duration(seconds: 2),
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.backgroundDark,
            appBar: AppBar(
              title: const Text('Checkout'),
              elevation: 0,
              backgroundColor: AppColors.surfaceDark,
              foregroundColor: AppColors.textPrimaryDark,
            ),
            body: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const CheckoutSectionTitle(title: 'Shipping address'),
                  const SizedBox(height: 12),
                  CheckoutAddressCard(address: state.shippingAddress),
                  const SizedBox(height: 24),
                  const CheckoutSectionTitle(title: 'Payment method'),
                  const SizedBox(height: 12),
                  ...CheckoutService.paymentMethods.map(
                    (method) => CheckoutPaymentTile(
                      method: method,
                      isSelected: method == state.selectedPaymentMethod,
                      onTap: () => context.read<CheckoutCubit>().selectPaymentMethod(method),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const CheckoutSectionTitle(title: 'Order summary'),
                  const SizedBox(height: 12),
                  ...state.items.map(
                    (item) => CheckoutOrderItem(item: item),
                  ),
                  const SizedBox(height: 16),
                  CheckoutPriceRow(label: 'Subtotal', amount: state.subtotal),
                  const SizedBox(height: 8),
                  CheckoutPriceRow(label: 'Shipping', amount: state.shippingFee),
                  const SizedBox(height: 8),
                  CheckoutPriceRow(label: 'Discount', amount: -state.discount),
                  const SizedBox(height: 16),
                  const Divider(color: AppColors.borderDark),
                  const SizedBox(height: 16),
                  CheckoutPriceRow(label: 'Total', amount: state.total, isTotal: true),
                  const SizedBox(height: 24),
                  state.orderPlaced
                      ? const CheckoutConfirmationCard()
                      : CheckoutActionButton(
                          isSubmitting: state.isSubmitting,
                          onPressed: () => context.read<CheckoutCubit>().placeOrder(),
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
