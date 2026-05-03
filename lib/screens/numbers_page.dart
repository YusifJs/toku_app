import 'package:flutter/material.dart';
import 'package:toku_app/components/numberr.dart';
import '../models/number.dart';

class NumbersPage extends StatelessWidget {
  const NumbersPage({super.key});

  final List<Number> numberlist = const [
    Number("assets/images/numbers/number_one.png", "Ichi", "One",
        "sounds/numbers/number_one_sound.mp3"),
    Number("assets/images/numbers/number_two.png", "Ni", "Two",
        "sounds/numbers/number_two_sound.mp3"),
    Number("assets/images/numbers/number_three.png", "San", "Three",
        "sounds/numbers/number_three_sound.mp3"),
    Number("assets/images/numbers/number_four.png", "Yon", "Four",
        "sounds/numbers/number_four_sound.mp3"),
    Number("assets/images/numbers/number_five.png", "Go", "Five",
        "sounds/numbers/number_five_sound.mp3"),
    Number("assets/images/numbers/number_six.png", "Roku", "Six",
        "sounds/numbers/number_six_sound.mp3"),
    Number("assets/images/numbers/number_seven.png", "Nana", "Seven",
        "sounds/numbers/number_seven_sound.mp3"),
    Number("assets/images/numbers/number_eight.png", "Hachi",
        "Eight", "sounds/numbers/number_eight_sound.mp3"),
    Number("assets/images/numbers/number_nine.png", "Kyū", "Nine",
        "sounds/numbers/number_nine_sound.mp3"),
    Number("assets/images/numbers/number_ten.png", "Jū", "Ten",
        "sounds/numbers/number_ten_sound.mp3"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Numbers"),
          backgroundColor: Color(0xFF46322B),
        ),
        body: ListView.builder(
          itemCount: numberlist.length,
          itemBuilder: (context, index) {
            return Numberr(
              number: numberlist[index],
              color: Colors.orange,
            );
          },
        ));
  }
}
