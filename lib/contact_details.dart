import 'package:flutter/material.dart';

class ContactDetails extends StatelessWidget {
  final String name;
  final CircleAvatar photoWidget;
  final String number;

  const ContactDetails({
    super.key,
    required this.name,
    required this.photoWidget,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Details'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Transform.scale(
              scale: 3.0,
              child: photoWidget,
            ),
            const SizedBox(height: 60),
            Text(
              name,
              style: const TextStyle(
                fontFamily: 'Condiment',
                fontSize: 48.0,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              number,
              style: const TextStyle(
                fontSize: 24.0,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}