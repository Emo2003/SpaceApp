import 'package:flutter/material.dart';

class HomePageAppBar extends StatelessWidget {
  final bool isDescription;
  const HomePageAppBar({super.key , this.isDescription=false});

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        Container(
          child: Image.asset("assets/images/Rectangle 4.png",
              fit: BoxFit.cover,
              width: double.infinity),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment. bottomCenter,
                  colors: [
                    Color(0x000E0E0E),
                    Color(0xFF0E0E0E),
                  ],
                  stops: [0, 0.90]
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              child:
              Center(
                child: Text("Explore" , style: TextStyle(fontSize:24  ,
                    fontWeight:  FontWeight.w700 ,
                    color: Color(0xffFFFFFF)),),
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text("Which planet\nwould you like to explore?" , style: TextStyle(fontSize:24  ,
                  fontWeight:  FontWeight.w700 ,
                  color: Color(0xffFFFFFF)),),
            ),
          ],
        ),
      ],
    );
  }
}
