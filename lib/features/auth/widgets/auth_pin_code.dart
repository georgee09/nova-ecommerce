import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

typedef PinCompleted = void Function(String pin);

class AuthPinCode extends StatefulWidget {
  final int length;
  final PinCompleted? onCompleted;

  const AuthPinCode({
    super.key,
    this.length = 5,
    this.onCompleted,
  });

  @override
  State<AuthPinCode> createState() => _AuthPinCodeState();
}

class _AuthPinCodeState extends State<AuthPinCode> {
  late final List<FocusNode> _focusNodes;
  late final List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
    _controllers = List.generate(widget.length, (_) => TextEditingController());
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.isEmpty) return;
    final ch = value.replaceAll('\n', '');
    _controllers[index].text = ch.substring(0, 1);
    if (index + 1 < _focusNodes.length) {
      _focusNodes[index + 1].requestFocus();
    } else {
      _focusNodes[index].unfocus();
    }

    final pin = _controllers.map((c) => c.text).join();
    if (pin.length == widget.length) {
      widget.onCompleted?.call(pin);
    }
  }

  void _onKeyBackspace(int index, RawKeyEvent event) {
    if (event is RawKeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.backspace) {
        if (_controllers[index].text.isEmpty && index > 0) {
          _focusNodes[index - 1].requestFocus();
          _controllers[index - 1].clear();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.length, (i) {
        return SizedBox(
          width: 52,
          child: RawKeyboardListener(
            focusNode: FocusNode(),
            onKey: (e) => _onKeyBackspace(i, e),
            child: TextFormField(
              controller: _controllers[i],
              focusNode: _focusNodes[i],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                counterText: '',
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
              ),
              onChanged: (v) => _onChanged(i, v),
              style: const TextStyle(letterSpacing: 8, fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        );
      }),
    );
  }
}
