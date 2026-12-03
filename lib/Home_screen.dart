import 'package:flutter/material.dart';
import 'package:get/get.dart';

// होम स्क्रीन विजेट
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('खेलो और जीतो'),
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LudoScreen()),
            );
          },
          child: const Text('Play Ludo'),
        ),
      ),
    );
  }
}

// लूडो गेम डेटा मॉडल
class TokenModel {
  int id;
  String color;
  int position;
  bool isHome;
  TokenModel({required this.id, required this.color, required this.position, required this.isHome});
}

// लूडो गेम लॉजिक कंट्रोलर
class LudoGameController extends GetxController {
  var diceValue = 1.obs;
  var tokens = <TokenModel>[
    TokenModel(id: 1, color: 'Red', position: 0, isHome: true),
    TokenModel(id: 2, color: 'Red', position: 0, isHome: true),
    TokenModel(id: 3, color: 'Green', position: 0, isHome: true),
    TokenModel(id: 4, color: 'Blue', position: 0, isHome: true),
  ].obs;

  void rollDice() {
    diceValue.value = 1 + DateTime.now().millisecondsSinceEpoch % 6;
  }

  void moveToken(int tokenId) {
    int index = tokens.indexWhere((t) => t.id == tokenId);
    if (index != -1) {
      tokens[index].isHome = false;
      tokens[index].position = (tokens[index].position + diceValue.value) % 52;
      tokens.refresh();
    }
  }
}

// मुख्य लूडो स्क्रीन
class LudoScreen extends StatelessWidget {
  LudoScreen({super.key});
  final LudoGameController controller = Get.put(LudoGameController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Khelo Aur Jeeto - Ludo')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  children: [
                    CustomPaint(
                      size: Size.infinite,
                      painter: LudoBoardPainter(),
                    ),
                    Obx(() {
                      return Stack(
                        children: controller.tokens.map((token) {
                          return Positioned(
                            left: token.isHome ? 20.0 * token.id : (token.position * 10.0) % 300,
                            top: token.isHome ? 20.0 : ((token.position * 10.0) ~/ 300) * 20.0,
                            child: GestureDetector(
                              onTap: () => controller.moveToken(token.id),
                              child: CircleAvatar(
                                backgroundColor: _getTokenColor(token.color),
                                radius: 12,
                                child: Text(
                                  '${token.id}',
                                  style: const TextStyle(color: Colors.white, fontSize: 12),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Obx(() => Text(
                      'Dice: ${controller.diceValue.value}',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    )),
                ElevatedButton(
                  onPressed: () => controller.rollDice(),
                  child: const Text('Roll Dice'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getTokenColor(String color) {
    switch (color) {
      case 'Green': return Colors.green;
      case 'Blue': return Colors.blue;
      default: return Colors.red;
    }
  }
}

// लूडो बोर्ड पेंटर
class LudoBoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final cellSize = size.width / 15;
    for (int i = 0; i <= 15; i++) {
      canvas.drawLine(Offset(0, i * cellSize), Offset(size.width, i * cellSize), paint);
      canvas.drawLine(Offset(i * cellSize, 0), Offset(i * cellSize, size.height), paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
