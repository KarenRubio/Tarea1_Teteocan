import 'package:flame/game.dart';
import 'package:flutter/material.dart';

class MyGame extends FlameGame {
  // Posición inicial del cuadrado
  double posX = 0;
  double posY = 0;

  // Tamaño del cuadrado
  final double squareSize = 100;

  // Velocidad en píxeles por segundo
  double speedX = 100;

  @override
  void onLoad() {
    // Iniciar el cuadrado en el centro
    posX = size.x / 2 - squareSize / 2;
    posY = size.y / 2 - squareSize / 2;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Fondo negro
    final paintBlack = Paint()..color = Colors.black;
    canvas.drawRect(size.toRect(), paintBlack);

    // Cuadrado rojo
    final paintRed = Paint()..color = Colors.red;
    canvas.drawRect(
      Rect.fromLTWH(posX, posY, squareSize, squareSize),
      paintRed,
    );
  }

  @override
  void update(double dt) {
    // Movimiento horizontal
    posX += speedX * dt;

    // Rebote en los bordes
    if (posX <= 0 || posX + squareSize >= size.x) {
      speedX = -speedX;
    }
  }
}

