import 'dart:math';
import 'package:flutter/material.dart';

class LudoScreen extends StatefulWidget {
  const LudoScreen({super.key});

  @override
  State<LudoScreen> createState() => _LudoScreenState();
}

class _LudoScreenState extends State<LudoScreen> {
  int players = 4;
  int dice = 1;
  bool rolled = false;
  int currentPlayer = 0;

  final Random random = Random();

  final List<String> names = [
    'लाल खिलाड़ी',
    'हरा खिलाड़ी',
    'पीला खिलाड़ी',
    'नीला खिलाड़ी',
  ];

  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.amber,
    Colors.blue,
  ];

  final List<List<int>> tokens = [
    [0, 0, 0, 0],
    [0, 0, 0, 0],
    [0, 0, 0, 0],
    [0, 0, 0, 0],
  ];

  void rollDice() {
    if (rolled) return;

    setState(() {
      dice = random.nextInt(6) + 1;
      rolled = true;
    });
  }

  void moveToken(int index) {
    if (!rolled) return;

    if (tokens[currentPlayer][index] == 0 && dice != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('गोटी निकालने के लिए 6 चाहिए')),
      );
      return;
    }

    setState(() {
      tokens[currentPlayer][index] += dice;
      rolled = false;

      if (dice != 6) {
        currentPlayer = (currentPlayer + 1) % players;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: AppBar(
        title: const Text(
          'खेलो और जीतो - Ludo',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'खिलाड़ियों की संख्या चुनें',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      players = 2;
                      currentPlayer = 0;
                    });
                  },
                  child: const Text('2 खिलाड़ी'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      players = 4;
                      currentPlayer = 0;
                    });
                  },
                  child: const Text('4 खिलाड़ी'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                const Text(
                  'LUDO BOARD',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: colors[index].withValues(alpha: 0.15),
                        border: Border.all(
                          color: colors[index],
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            names[index],
                            style: TextStyle(
                              color: colors[index],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            alignment: WrapAlignment.center,
                            children: List.generate(4, (token) {
                              return IconButton(
                                onPressed: players > index
                                    ? () => moveToken(token)
                                    : null,
                                icon: const Icon(
                                  Icons.circle,
                                  size: 28,
                                ),
                                color: colors[index],
                              );
                            }),
                          ),
                          Text('गोटी: ${tokens[index].join(" | ")}'),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'अभी बारी: ${names[currentPlayer]}',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: colors[currentPlayer],
            ),
          ),
          const SizedBox(height: 15),
          Center(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                '$dice',
                style: const TextStyle(
                  fontSize: 55,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 55,
            child: ElevatedButton(
              onPressed: rolled ? null : rollDice,
              child: const Text(
                '🎲 पासा फेंको',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'पासा फेंकने के बाद अपनी गोटी पर टैप करें।',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
