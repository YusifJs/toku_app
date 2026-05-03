import 'package:flutter/material.dart';
import 'package:toku_app/models/number.dart';
import 'package:audioplayers/audioplayers.dart';

class Colorr extends StatelessWidget {
  const Colorr({Key? key, required this.colorModel, required this.color})
      : super(key: key);
  final ColorsModel colorModel;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
              color: Color(0xFFFEF6DB), child: Image.asset(colorModel.image)),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  colorModel.jpName,
                  style: TextStyle(color: Colors.black, fontSize: 25),
                ),
                Text(colorModel.enName,
                    style: TextStyle(color: Colors.white, fontSize: 25))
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
                  player.play(AssetSource(colorModel.sound));
                },
                icon: Icon(Icons.play_arrow, color: Colors.white, size: 30)),
          )
        ],
      ),
    );
  }
}
