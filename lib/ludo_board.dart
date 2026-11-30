import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LudoController extends GetxController {
  var currentPlayer = 0.obs;
  var diceValue = 1.obs;

  void rollDice() {
    diceValue.value = 1 + DateTime.now().millisecondsSinceEpoch % 6;
  }
}

class LudoBoardScreen extends GetView<LudoController> {
  @override
  Widget build(BuildContext context) {
    Get.put(LudoController());
    return Scaffold(
      appBar: AppBar(title: Text('Khelo Aur Jeeto - Ludo')),
      body: Column(
        children: [
          Expanded(
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                color: Colors.white,
                child: CustomPaint(
                  painter: LudoBoardPainter(),
                ),
              ),
            ),
          ),
          Obx(() => Text('Current Player: ${controller.currentPlayer.value}')),
          Obx(() => Text('Dice Value: ${controller.diceValue.value}')),
          ElevatedButton(
            onPressed: () => controller.rollDice(),
            child: Text('Roll Dice'),
          ),
        ],
      ),
    );
  }
}

class LudoBoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.stroke;
    final cellSize = size.width / 15;

    // Draw grid
    for (int i = 0; i <= 15; i++) {
      canvas.drawLine(
        Offset(0, i * cellSize),
        Offset(size.width, i * cellSize),
        paint,
      );
      canvas.drawLine(
        Offset(i * cellSize, 0),
        Offset(i * cellSize, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
