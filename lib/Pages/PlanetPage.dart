import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:space/Widget/Text_Style.dart';
import '../Models/Planet_Model.dart';

class PlanetPage extends StatefulWidget {
  final Planet planet;
  const PlanetPage({super.key , required this.planet});

  @override
  State<PlanetPage> createState() => _PlanetPageState();
}

class _PlanetPageState extends State<PlanetPage> {
final _controller =Flutter3DController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0E0E0E),
      appBar: PreferredSize(preferredSize: Size.fromHeight(145),
          child:Stack(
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
                      child:Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: 10, horizontal: 16),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Color(0xffEE403D),
                              child: IconButton(onPressed: (){
                                Navigator.of(context).pop(context);
                              },
                                icon: Icon(Icons.arrow_back) ,
                                color: Colors.white,),
                            ),
                            Spacer(flex: 2,),
                            Text(widget.planet.planetName ,
                              style: TextStyle(fontSize: 24 ,
                                  fontWeight: FontWeight.w700 ,
                                  color: Colors.white),),
                            Spacer(flex: 3,)
                          ],
                        ),
                      )
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(widget.planet.title ,
                      style: TextStyle(fontSize:24  ,
                          fontWeight:  FontWeight.w700 ,
                          color: Color(0xffFFFFFF)),),
                  ),
                ],
              ),
            ],)
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: 18, vertical: 18
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 400,
               child: Flutter3DViewer(
                   src: widget.planet.model3D,
                   controller: _controller,
                 enableTouch: true,
               ),
                ),
              Text("About", style: TextStyle(
                  fontSize:24 ,
                  fontWeight: FontWeight.w700 ,
                  color: Colors.white),),
              SizedBox(
                height: 8,
              ),
              Text(widget.planet.about,
                style: TextStyle(fontSize: 16
                    , fontWeight: FontWeight.w300
                    , color: Colors.white),),
            Texts(text: "Distance from Sun (km) :  ${widget.planet.distanceFromSun}"),
              Texts(text: "Length of Day (hours) :  ${widget.planet.lengthOfDay}"),
              Texts(text: "Orbital Period (Earth years) :  ${widget.planet.orbitalPeriod}"),
              Texts(text: "Radius (km) :   ${widget.planet.radius}"),
              Texts(text: "Mass (kg) :   ${widget.planet.mass}"),
              Texts(text: "Gravity (m/s²) :   ${widget.planet.gravity}"),
              Texts(text: "Surface Area (km²) :   ${widget.planet.surfaceArea}"),

            ],
          ),
        ),
      ),
    );
  }
}
