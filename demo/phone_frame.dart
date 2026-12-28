import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The app is drawn for a phone, so on a wide screen the demo keeps to a phone's shape in the middle of the page.
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});

  /// Just wide enough for the product cards (350) with the same 24 margin on both sides.
  static const Size phone = Size(398, 862);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (media.size.width < 600) return child;

    final size = Size(
      phone.width,
      math.min(phone.height, media.size.height - 32),
    );
    return ColoredBox(
      color: const Color(0xFFE9E7E2),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: SizedBox.fromSize(
            size: size,
            // The screens ask MediaQuery how big the screen is; tell them the frame's size.
            child: MediaQuery(data: media.copyWith(size: size), child: child),
          ),
        ),
      ),
    );
  }
}
