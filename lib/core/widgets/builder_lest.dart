import 'package:cosmic/core/constants/app_assets.dart';
import 'package:flutter/material.dart';

class BuilderLest extends StatelessWidget {
  final String image;
  final String name;
  const BuilderLest({super.key, required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 33,backgroundColor: Colors.white,
          child: CircleAvatar(radius: 31,backgroundColor: Colors.black,
            child: CircleAvatar(radius: 28, backgroundImage: AssetImage(image)),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: TextStyle(color: Color(0xffeaf4f4),fontSize: 10),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
