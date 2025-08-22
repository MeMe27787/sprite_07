import 'package:flame/sprite.dart';
import 'package:flame/flame.dart';
import 'package:flame/components.dart';
import 'package:sprite_07/utils/create_animation_by_limit.dart';

class PlayerSpriteSheetComponentAnimation extends SpriteAnimationComponent with HasGameReference{
late double screenWidth;
late double screenHeight;

late double centerX;
late double centerY;

final double spriteSheetWidth = 680;
final double spriteSheetHeight = 472;

late SpriteAnimation dinoAnimation;

@override
  void onLoad() async {
    final spriteImage = await Flame.images.load('dino.png');
    final spriteSheet = SpriteSheet(image: spriteImage,srcSize: Vector2(spriteSheetWidth, spriteSheetHeight));

dinoAnimation = spriteSheet.createAnimationByLimit(xInit: 6, yInit: 2, step: 10, sizeX: 5, stepTime: .08);


animation = dinoAnimation;

screenWidth = game.size.x;
screenHeight = game.size.y;

size = Vector2(spriteSheetWidth, spriteSheetHeight);

centerX = (screenWidth/2)-(spriteSheetWidth/2);
centerY = (screenHeight/2)-(spriteSheetHeight/2);

position = Vector2(centerX, centerY);
  }
}