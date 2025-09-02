import 'package:flutter/material.dart';

class Texts extends StatelessWidget {
  final String text;
  Texts({super.key , required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 8,
        ),
        Text( text,
          style: TextStyle(fontSize: 16 ,
              fontWeight: FontWeight.w700 ,
              color: Colors.white),),
      ],
    );
  }
}
