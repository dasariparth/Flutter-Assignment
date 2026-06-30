import 'package:flutter/material.dart';

class Task44 extends StatelessWidget {
  Task44({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Avatar Badge')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AvatarBadge(imageUrl: 'https://picsum.photos/100?random=1', isOnline: true),
            SizedBox(width: 20),
            AvatarBadge(imageUrl: 'https://picsum.photos/100?random=2', isOnline: false),
          ],
        ),
      ),
    );
  }
}

class AvatarBadge extends StatelessWidget {
  final String imageUrl;
  final bool isOnline;

  AvatarBadge({super.key, required this.imageUrl, required this.isOnline});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundImage: NetworkImage(imageUrl),
        ),
        Positioned(
          right: 5,
          bottom: 5,
          child: Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(
              color: isOnline ? Colors.green : Colors.grey,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
