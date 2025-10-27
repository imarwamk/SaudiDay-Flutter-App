import 'package:flutter/material.dart';

class NationalBanner extends StatelessWidget {
  const NationalBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 70),
      child: Image.asset("assets/images/ksa_logo.png"),
    );
  }
}

class NationalLogo extends StatelessWidget {
  const NationalLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset("assets/item_img/ksa_logo.png");
  }
}
