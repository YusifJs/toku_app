import 'package:flutter/material.dart';
import 'package:toku_app/components/colorr.dart';
import '../models/number.dart';

class ColorsPage extends StatelessWidget {
  const ColorsPage({super.key});

  final List<ColorsModel> numberlist = const [
    ColorsModel("assets/images/colors/color_black.png", "Kuro", "Black",
        "sounds/colors/black.wav"),
    ColorsModel("assets/images/colors/color_brown.png", "Chairo", "Brown",
        "sounds/colors/brown.wav"),
    ColorsModel("assets/images/colors/yellow.png", "Kiiro", "Yellow",
        "sounds/colors/yellow.wav"),
    ColorsModel("assets/images/colors/color_dusty_yellow.png", "Kasshoku",
        "Dusty Yellow", "sounds/colors/dustyyellow.wav"),
    ColorsModel("assets/images/colors/color_gray.png", "Haiiro", "Gray",
        "sounds/colors/gray.wav"),
    ColorsModel("assets/images/colors/color_green.png", "Midori", "Green",
        "sounds/colors/green.wav"),
    ColorsModel("assets/images/colors/color_red.png", "Aka", "Red",
        "sounds/colors/red.wav"),
    ColorsModel("assets/images/colors/color_white.png", "Shiro", "White",
        "sounds/colors/white.wav"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Colors"), 
          backgroundColor: Color(0xFF46322B),
        ),
        body: ListView.builder(
          itemCount: numberlist.length,
          itemBuilder: (context, index) {
            return Colorr(
              colorModel: numberlist[index],
              color: Colors.purple,
            );
          },
        ));
  }
}
