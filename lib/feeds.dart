import 'package:flutter/material.dart';

class Feed extends StatefulWidget {
  const Feed({super.key});

  @override
  State<Feed> createState() => _FeedState();
}

class _FeedState extends State<Feed> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 100),
        Center(
          child: Text(
            'Feed Page',
            style: TextStyle(fontSize: 24, color: Color(0xff7F7F7F)),
          ),
        ),
      ],
    );
  }
}