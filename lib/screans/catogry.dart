import 'package:flutter/material.dart';

class Catogry extends StatelessWidget {
  const Catogry({super.key, required this.image, required this.text});
  final String image;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade300,
            ),
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Image.asset(
                image,
                fit: BoxFit.contain,
                height: 70,
                width: 70,
              ),
            ),
          ),
        ),
        Text(text, style: TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}
