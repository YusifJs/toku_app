import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:toku_app/models/phrasesmodel.dart';

class Phrases extends StatelessWidget {
  const Phrases({Key? key, required this.phrases, required this.color})
      : super(key: key);
  final PhrasesModel phrases;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phrases.jpName,
                  style: TextStyle(color: Colors.black, fontSize: 22),
                ),
                Text(phrases.enName,
                    style: TextStyle(color: Colors.white, fontSize: 22))
              ],
            ),
          ),
          Spacer(
            flex: 1,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
                onPressed: () {
                  final player = AudioPlayer();
                  player.play(AssetSource(phrases.sound));
                },
                icon: Icon(Icons.play_arrow, color: Colors.white, size: 30)),
          )
        ],
      ),
    );
  }
}
