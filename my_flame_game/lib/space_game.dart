import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'dart:math';

import 'player.dart';
import 'enemy.dart';

class SpaceGame extends FlameGame with HasCollisionDetection {
  late Player player;
  late JoystickComponent joystick;
  Random random = Random();
  double spawnTimer = 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    joystick = JoystickComponent(
      knob: CircleComponent(radius: 20, paint: Paint()..color = Colors.blue),
      background: CircleComponent(radius: 50, paint: Paint()..color = Colors.black26),
      margin: const EdgeInsets.only(left: 40, bottom: 40),
    );
    add(joystick);

    player = Player();
    add(player);

    final fireButton = ButtonComponent(
      button: CircleComponent(radius: 30, paint: Paint()..color = Colors.red),
      buttonDown: CircleComponent(radius: 30, paint: Paint()..color = Colors.deepOrange),
      position: Vector2(size.x - 80, size.y - 80),
      onPressed: () => player.shoot(),
    );
    add(fireButton);
  }

  @override
  void update(double dt) {
    super.update(dt);
    player.moveDirection = joystick.relativeDelta;

    // spawn enemy mỗi 2 giây
    spawnTimer += dt;
    if (spawnTimer > 2) {
      spawnTimer = 0;
      spawnEnemy();
    }
  }

  void spawnEnemy() {
    final x = random.nextDouble() * (size.x - 64) + 32;
    final enemy = Enemy(startPosition: Vector2(x, -50));
    add(enemy);
  }
}
