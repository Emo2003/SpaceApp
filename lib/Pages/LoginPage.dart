import 'package:flutter/material.dart';

import '../Widget/Explore_Button.dart';
import 'HomePage.dart';

class LoginPage  extends StatelessWidget {
  const LoginPage ({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        image: DecorationImage
          (image: AssetImage("assets/images/Login.png"))
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
       body: SafeArea(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
            Spacer(),
             Padding(
               padding: const EdgeInsets.only(left: 16),
               child: Text("Explore\nThe\nUniverse "
                 , style: TextStyle(fontWeight: FontWeight.w900
                     , fontSize: 48 , color: Color(0xffFFFFFF)),),
             ),
             Spacer(),
             ExploreButton(text: "Explore", onPressed: (){
               Navigator.of(context).push(MaterialPageRoute(
                   builder: (context)=> HomePage()));
             })
               ],
         ),
       ),
      ),
    );
  }
}

