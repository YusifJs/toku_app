import 'package:flutter/material.dart';
import 'package:toku_app/screens/colors_page.dart';
import 'package:toku_app/screens/family_members_page.dart';
import 'package:toku_app/screens/numbers_page.dart';
import 'package:toku_app/screens/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF6DB),
      appBar: AppBar(
        elevation: 12,
        title: const Text(
          "Toku",
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 26),
        ),
        backgroundColor: const Color(0xFF46322B),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 22),
        child: Column(
          children: [
            TokuContainer(Colors.orange, "Numbers", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context) {
                return const NumbersPage();
              }));
            }),
            TokuContainer(Colors.green, "Family Members", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context) {
                return const FamilyMembersPage();
              }));
            }),
            TokuContainer(Colors.purple, "Colors", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context) {
                return const ColorsPage();
              }));
            }),
            TokuContainer(Colors.blue, "Phrases", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context) {
                return const PhrasesPage();
              }));
            })
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class TokuContainer extends StatelessWidget {
  TokuContainer(this.color, this.text, this.onTap, {super.key});
  final String? text;
  final Color? color;
  Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black,
                  blurRadius: 6,
                  offset: Offset(1, 2))
            ]),
        height: 65,
        child: Text(
          text!,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}
