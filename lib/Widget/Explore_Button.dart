import 'package:flutter/material.dart';

class ExploreButton extends StatelessWidget {
  final String text;
  final Function onPressed;
  const ExploreButton({super.key , required this.text , required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 7,horizontal: 16),
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffEE403D),
                minimumSize: Size.fromHeight(60)
            ),
            onPressed: (){
              onPressed();
            }, child: Row(
          children: [
            Text(text , style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600 , color: Colors.white),),
            Spacer(),
            Icon(Icons.arrow_forward_sharp , color: Colors.white,)
          ],
        )),
      ),
    );
  }
}
