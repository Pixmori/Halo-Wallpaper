import 'dart:ui';

import 'package:flutter/material.dart';

class BlurView extends StatefulWidget {
  late Widget child;

  BlurView({super.key, required this.child});

  @override
  State<BlurView> createState() => _BlurViewState();
}

class _BlurViewState extends State<BlurView> {
  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), child: widget.child),
    );
  }
}
