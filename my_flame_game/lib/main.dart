import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'space_game.dart';

void main() {
  final game = SpaceGame();
  runApp(GameWidget(game: game));
}
