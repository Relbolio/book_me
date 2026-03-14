import 'package:flutter/material.dart';

/// Widget de saisie de code OTP (4-6 chiffres)
class OtpInput extends StatelessWidget {
  final int length;
  final ValueChanged<String> onCompleted;

  const OtpInput({
    super.key,
    this.length = 6,
    required this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: Implementer
    return const SizedBox.shrink();
  }
}
