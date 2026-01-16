import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.green[900],
        appBar: AppBar(
          backgroundColor: Colors.red[900],
          title: const Center(
            child: Text(
              'Dice app',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        body: const dice_app(),
      ),
    ),
  );
}

class dice_app extends StatefulWidget {
  const dice_app({super.key});

  @override
  State<dice_app> createState() => _dice_appState();
}

var DiceNumber = 1;

class _dice_appState extends State<dice_app> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 150,
            child: TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                foregroundColor: Colors.green[900],
              ),
              onPressed: () {
                setState(() {
                  print('$DiceNumber pressed');
                  DiceNumber = Random().nextInt(6) + 1;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'images/dice$DiceNumber.jpg',
                    width: 120,
                  ),
                  SizedBox(height: 50),
                  Text(
                    'Press the dice',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );ls

  }
}
