import 'package:bloc/bloc.dart';

import '../services/checkout_service.dart';
import 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit()
      : super(
          CheckoutState(
            shippingAddress: CheckoutService.shippingAddress,
            selectedPaymentMethod: CheckoutService.paymentMethods.first,
            items: CheckoutService.fetchOrderItems(),
          ),
        );

  void selectPaymentMethod(String method) {
    emit(state.copyWith(selectedPaymentMethod: method));
  }

  Future<void> placeOrder() async {
    if (state.isSubmitting) return;
    emit(state.copyWith(isSubmitting: true));
    await Future.delayed(const Duration(milliseconds: 750));
    emit(state.copyWith(isSubmitting: false, orderPlaced: true));
  }
}
