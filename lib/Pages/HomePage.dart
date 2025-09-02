import 'package:flutter/material.dart';
import '../Models/List_Of_Planet.dart';
import '../Models/Planet_Model.dart';
import '../Widget/Explore_Button.dart';
import '../Widget/HomePage_Appbar.dart';
import 'PlanetPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _pageController = PageController();
  int current_index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0E0E0E),
      appBar:PreferredSize(preferredSize: Size.fromHeight(200),
        child:
        HomePageAppBar(),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24 , horizontal: 16),
            child: Container(
              height: 350,
              child:PageView.builder(
                controller: _pageController,
                itemBuilder:(context,index)=>Image.asset(
                  planets[index].pngImage,
                  fit: BoxFit.scaleDown,
                ),
                itemCount: planets.length,

              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
                vertical: 38,horizontal: 16
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xffEE403D),
                  child: IconButton(onPressed: goToPreviousPage,
                    icon: Icon(Icons.arrow_back) ,
                    color: Colors.white,),
                ),
                Spacer(),
                Text(planets[current_index].planetName ,
                  style: TextStyle(color: Colors.white ,
                      fontSize: 24 ,
                      fontWeight: FontWeight.w700),),
                Spacer(),
                CircleAvatar(
                  backgroundColor: Color(0xffEE403D),
                  child: IconButton(onPressed: goToNextPage,
                    icon: Icon(Icons.arrow_forward) ,
                    color: Colors.white,),
                ),

              ],
            ),
          ),
          Spacer(),
          ExploreButton(
            text: "Explore ${planets[current_index].planetName}"
            , onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>PlanetPage(planet:Planet(
                planetName: planets[current_index].planetName,
                pngImage: planets[current_index].pngImage,
                buttonText: planets[current_index].buttonText,
                model3D: planets[current_index].model3D,
                title: planets[current_index].title,
                about: planets[current_index].about,
                distanceFromSun: planets[current_index].distanceFromSun,
                lengthOfDay: planets[current_index].lengthOfDay,
                orbitalPeriod: planets[current_index].orbitalPeriod,
                radius: planets[current_index].radius,
                mass: planets[current_index].mass,
                gravity: planets[current_index].gravity,
                surfaceArea: planets[current_index].surfaceArea
            ),)));
          },
          )
        ],
      ),
    );
  }
  void goToPreviousPage() {
    if (current_index > 0) {
      setState(() {
        current_index--;
      });
      _pageController.animateToPage(
        current_index,
        duration: Duration(milliseconds: 300),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  void goToNextPage() {
    if (current_index < planets.length - 1) {
      setState(() {
        current_index++;
      });
      _pageController.animateToPage(
        current_index,
        duration: Duration(milliseconds: 300),
        curve: Curves.fastOutSlowIn,
      );
    }
  }


}
