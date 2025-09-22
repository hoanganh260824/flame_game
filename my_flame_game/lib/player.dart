import 'package:flame/components.dart';
import 'bullet.dart';

class Player extends SpriteComponent with HasGameRef {
  Vector2 moveDirection = Vector2.zero();
  double speed = 300;

  Player() : super(size: Vector2(64, 64));

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('player.png');
    position = Vector2(gameRef.size.x / 2, gameRef.size.y - 100);
    anchor = Anchor.center;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (moveDirection != Vector2.zero()) {
      position += moveDirection.normalized() * speed * dt;
    }

    position.clamp(
      Vector2(size.x / 2, size.y / 2),
      Vector2(gameRef.size.x - size.x / 2, gameRef.size.y - size.y / 2),
    );
  }

  void shoot() {
    final bulletStart = Vector2(position.x, position.y - size.y / 2);
    gameRef.add(Bullet(startPosition: bulletStart));
  }
}
