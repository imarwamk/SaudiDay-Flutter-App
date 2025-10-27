import 'dart:ui';

import 'package:flutter/material.dart';

class GlassScreen extends StatelessWidget {
  final Widget? child;
  const GlassScreen({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white, width: 0.7)
                  ),
                  child: child),
              ),
            ),
          ],
      ),
    );
  }
}
