import 'package:flutter/material.dart';
import 'package:toku_app/components/phrases.dart';
import 'package:toku_app/models/phrasesmodel.dart';

class PhrasesPage extends StatelessWidget {
  const PhrasesPage({super.key});

  final List<PhrasesModel> phraseslist = const [
    PhrasesModel(
        "Kimasu ka?", "Are You Coming?", "sounds/phrases/are_you_coming.wav"),
    PhrasesModel("Tōroku o wasurenaide kudasai", "Don't Forget to Subscribe",
        "sounds/phrases/dont_forget_to_subscribe.wav"),
    PhrasesModel("Kibun wa dō desu ka?", "How are you feeling?",
        "sounds/phrases/how_are_you_feeling.wav"),
    PhrasesModel("Anime ga daisuki desu", "I love anime",
        "sounds/phrases/i_love_anime.wav"),
    PhrasesModel("Puroguramingu ga daisuki desu", "I love programming",
        "sounds/phrases/i_love_programming.wav"),
    PhrasesModel("Puroguramingu wa kantan desu", "Programming is easy",
        "sounds/phrases/programming_is_easy.wav"),
    PhrasesModel("Onamae wa nan desu ka?", "What is your name?",
        "sounds/phrases/what_is_your_name.wav"),
    PhrasesModel("Doko ni ikimasu ka?", "Where are you going?",
        "sounds/phrases/where_are_you_going.wav"),
    PhrasesModel(
        "Hai, ikimasu", "Yes, I'm coming", "sounds/phrases/yes_im_coming.wav"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Phrases"),
          backgroundColor: Color(0xFF46322B),
        ),
        body: ListView.builder(
          itemCount: phraseslist.length,
          itemBuilder: (context, index) {
            return Phrases(
              phrases: phraseslist[index],
              color: Colors.blue,
            );
          },
        ));
  }
}
