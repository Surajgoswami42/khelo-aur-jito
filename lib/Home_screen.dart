import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'खेलो और जीतो',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.sports_esports,
              size: 100,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 20),
            const Text(
              'खेलो और जीतो',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 220,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('PLAY'),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: 220,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('INVITE CODE'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
