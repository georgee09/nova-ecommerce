import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nova_ecommerce/core/theme/logo.dart';
import '../services/auth_service.dart';
import '../viewmodels/auth_bloc.dart';
import '../viewmodels/auth_event.dart';
import '../viewmodels/auth_state.dart';
import '../widgets/auth_form_card.dart';
import '../widgets/auth_primary_button.dart';
import '../widgets/auth_pin_code.dart';

class VerificationCodeScreen extends StatelessWidget {
  const VerificationCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(AuthService()),
      child: const _VerificationCodeView(),
    );
  }
}

class _VerificationCodeView extends StatefulWidget {
  const _VerificationCodeView();

  @override
  State<_VerificationCodeView> createState() => _VerificationCodeViewState();
}

class _VerificationCodeViewState extends State<_VerificationCodeView> {
  final _formKey = GlobalKey<FormState>();
  String _code = '';

  @override
  void dispose() {
    super.dispose();
  }

  void _submit() {
    if (_code.trim().length != 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the 5-digit verification code'),
        ),
      );
      return;
    }

    context.read<AuthBloc>().add(AuthVerificationRequested(code: _code.trim()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Verification successful')),
            );
          }

          if (state is AuthFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Logo(),
                const SizedBox(height: 20),
                Text(
                  'Enter verification code',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Use the code sent to your email to verify your account and continue.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 28),
                AuthFormCard(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AuthPinCode(
                          length: 5,
                          onCompleted: (pin) {
                            setState(() {
                              _code = pin;
                            });
                          },
                        ),
                        const SizedBox(height: 20),
                        AuthPrimaryButton(
                          label: 'Verify code',
                          isLoading: isLoading,
                          onPressed: _submit,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
