import 'package:flutter/material.dart';

import '../Widget/Explore_Button.dart';
import 'HomePage.dart';

class LoginPage  extends StatelessWidget {
  const LoginPage ({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xff0E0E0E),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Image.asset(
                  'assets/images/Login.png',
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Explore\nThe\nUniverse " , style: TextStyle(fontWeight: FontWeight.w900 , fontSize: 48 , color: Color(0xffFFFFFF)),)),
              ),
              ExploreButton(text: "Explore", onPressed: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context)=> HomePage()));
              })
            ],
          ),
        ),
      ),
    );
  }
}

