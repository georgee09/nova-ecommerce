import 'package:equatable/equatable.dart';

import '../models/checkout_item_model.dart';

class CheckoutState extends Equatable {
  final String shippingAddress;
  final String selectedPaymentMethod;
  final List<CheckoutItem> items;
  final bool isSubmitting;
  final bool orderPlaced;

  const CheckoutState({
    required this.shippingAddress,
    required this.selectedPaymentMethod,
    required this.items,
    this.isSubmitting = false,
    this.orderPlaced = false,
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.total);

  double get shippingFee => 12.00;

  double get discount => 10.00;

  double get total => subtotal + shippingFee - discount;

  CheckoutState copyWith({
    String? shippingAddress,
    String? selectedPaymentMethod,
    List<CheckoutItem>? items,
    bool? isSubmitting,
    bool? orderPlaced,
  }) {
    return CheckoutState(
      shippingAddress: shippingAddress ?? this.shippingAddress,
      selectedPaymentMethod: selectedPaymentMethod ?? this.selectedPaymentMethod,
      items: items ?? this.items,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      orderPlaced: orderPlaced ?? this.orderPlaced,
    );
  }

  @override
  List<Object?> get props => [shippingAddress, selectedPaymentMethod, items, isSubmitting, orderPlaced];
}
