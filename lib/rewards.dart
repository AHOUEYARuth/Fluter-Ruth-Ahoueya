import 'package:flutter/material.dart';

class Reward extends StatefulWidget {
  const Reward({super.key});

  @override
  State<Reward> createState() => _RewardState();
}

class _RewardState extends State<Reward> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 100),
         Center(
          child: Text(
            'Reward Page',
            style: TextStyle(fontSize: 24, color: Color(0xff7F7F7F)),
          ),
        ),
      ],
    );
  }
}