import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'bullet.dart';

class Enemy extends SpriteComponent with HasGameRef, CollisionCallbacks {
  double speed = 100;
  double hp = 3; // máu cơ bản

  Enemy({required Vector2 startPosition})
      : super(size: Vector2(64, 64), position: startPosition.clone());

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('chicken.png'); // ảnh enemy
    anchor = Anchor.center;

    // collider
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Enemy bay xuống
    position.add(Vector2(0, 1) * speed * dt);

    // nếu rớt khỏi màn hình thì remove
    if (position.y > gameRef.size.y + size.y) {
      removeFromParent();
    }
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is Bullet) {
      hp -= 1;
      other.removeFromParent(); // đạn biến mất khi trúng

      if (hp <= 0) {
        removeFromParent(); // enemy chết
      }
    }
  }
}
