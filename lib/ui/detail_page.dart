import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/game_model.dart';

class DetailPage extends StatefulWidget {
  final GameModel game;
  final int index;
  const DetailPage({super.key, required this.game, required this.index});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Positioned(
            top: 40,
            left: 90,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Image.asset(
           widget.game.gameImg,
           width: double.infinity,
           height: 250,
           fit: BoxFit.cover,
          ), 
          Text(widget.game.gameName,
          style: const TextStyle(
            fontSize: 20, fontWeight: FontWeight.bold
          ),
          ),
          Text(widget.game.gamePublisher,
            style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 20),
          Text(widget.game.gamePublishDate,
            style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 20),
          Text(widget.game.gameDesc,
            style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 20),
        ],
      )
    );
  }
}
