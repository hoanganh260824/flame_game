import 'package:flame/components.dart';
import 'package:flame/collisions.dart';

class Bullet extends SpriteComponent with HasGameRef, CollisionCallbacks {
  final double speed = 400;

  Bullet({required Vector2 startPosition})
      : super(size: Vector2(16, 32), position: startPosition.clone());

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('bullet.png');
    anchor = Anchor.center;

    // collider
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.add(Vector2(0, -1) * speed * dt);

    if (position.y < -size.y) {
      removeFromParent();
    }
  }
}
