import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -260,
                left: 0,
                right: 0,
                child: Image.asset(
                  "assets/images/coffee_image.png",
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [CircleAvatar(), CircleAvatar(), Icon(Icons.delete)],
          ),
        ],
      ),
    );
  }
}
