import 'package:flutter/material.dart';
import 'package:toku_app/components/familymemberr.dart';
import '../models/number.dart';

class FamilyMembersPage extends StatelessWidget {
  const FamilyMembersPage({super.key});

  final List<FamilyMemberModel> numberlist = const [
    FamilyMemberModel("assets/images/family_members/family_father.png",
        "Otōsan", "Father", "sounds/family_members/father.wav"),
    FamilyMemberModel("assets/images/family_members/family_mother.png",
        "Okāsan", "Mother", "sounds/family_members/mother.wav"),
    FamilyMemberModel("assets/images/family_members/family_daughter.png",
        "Musume", "Daughter", "sounds/family_members/daughter.wav"),
    FamilyMemberModel("assets/images/family_members/family_son.png", "Musuko",
        "Son", "sounds/family_members/son.wav"),
    FamilyMemberModel("assets/images/family_members/family_grandfather.png",
        "Ojīsan", "Grandfather", "sounds/family_members/grandfather.wav"),
    FamilyMemberModel("assets/images/family_members/family_grandmother.png",
        "Obāsan", "Grandmother", "sounds/family_members/grandmother.wav"),
    FamilyMemberModel("assets/images/family_members/family_older_brother.png",
        "Oniisan", "Older Brother", "sounds/family_members/olderbother.wav"),
    FamilyMemberModel("assets/images/family_members/family_older_sister.png",
        "Oneesan", "Older Sister", "sounds/family_members/oldersister.wav"),
    FamilyMemberModel("assets/images/family_members/family_younger_brother.png",
        "Otōto", "Younger Brother", "sounds/family_members/youngerbrohter.wav"),
    FamilyMemberModel("assets/images/family_members/family_younger_sister.png",
        "Imōto", "Younger Sister", "sounds/family_members/youngersister.wav"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Family Members"),
          backgroundColor: Color(0xFF46322B),
        ),
        body: ListView.builder(
          itemCount: numberlist.length,
          itemBuilder: (context, index) {
            return Familymemberr(
              member: numberlist[index],
              color: Colors.green,
            );
          },
        ));
  }
}
