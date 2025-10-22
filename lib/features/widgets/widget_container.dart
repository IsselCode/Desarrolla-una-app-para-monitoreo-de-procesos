import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:python_vision_system_app/core/app/decorations/active_neumorphist_decoration.dart';

class ContainerWidget extends StatelessWidget {

  String image;
  String name;
  VoidCallback onTap;
  VoidCallback onLongPress;

  ContainerWidget({
    super.key,
    required this.image,
    required this.name,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        decoration: activeNeumorphistDecoration(radius: 25),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              right: 0,
              left: 0,
              top: -60,
              child: Image.asset(image),
            ),
            Positioned(
              right: 0,
              left: 0,
              bottom: 25,
              child: Text(name, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),)
            )
          ],
        ),
      ),
    );
  }
}