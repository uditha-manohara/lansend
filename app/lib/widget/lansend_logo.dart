import 'package:flutter/material.dart';
import 'package:lansend_app/config/brand.dart';
import 'package:lansend_app/gen/assets.gen.dart';

class LANSendLogo extends StatelessWidget {
  final bool withText;
  final double size;

  const LANSendLogo({required this.withText, this.size = 160, super.key});

  @override
  Widget build(BuildContext context) {
    final logo = Semantics(
      image: true,
      label: LANSendBrand.productName,
      child: Assets.img.logo512.image(width: size, height: size),
    );

    if (!withText) {
      return logo;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        logo,
        const SizedBox(height: 14),
        const Text(
          LANSendBrand.productName,
          style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: -1),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(LANSendBrand.tagline, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
      ],
    );
  }
}
