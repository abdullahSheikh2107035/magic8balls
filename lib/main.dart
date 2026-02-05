import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(home: BallHomePage(),
  ));
}

class BallHomePage extends StatelessWidget {
  const BallHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ask Me Anything',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Ballpage(),
      backgroundColor: Colors.teal,
    );
  }
}

class Ballpage extends StatefulWidget {
  const Ballpage({super.key});

  @override
  State<Ballpage> createState() => _BallpageState();
}

class _BallpageState extends State<Ballpage> {
  int number = 1;
  void changeball() {
    setState(() {
      number = Random().nextInt(5) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: TextButton(
          child: Image.asset('images/ball$number.png'),
          onPressed: () {
            setState(() {
              changeball();
            });
          },
        ),
      ),
    );
  }
}
