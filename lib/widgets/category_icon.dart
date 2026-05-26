import 'package:flutter/material.dart';

class CategoryIcon extends StatelessWidget {

  final IconData icon;
  final String title;

  const CategoryIcon({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        Container(
          width: 65,
          height: 65,

          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            color: Colors.cyan,
            size: 30,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          title,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}