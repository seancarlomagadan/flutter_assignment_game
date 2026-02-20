import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Dashboard(),
    );
  }
}

/// ================= DASHBOARD =================

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "🩸 CRIME SCENE FILES",
              style: TextStyle(
                color: Colors.red,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Can you solve all 5 crime levels?\nOne wrong move and the case resets.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade900,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CrimeGame()),
                );
              },
              child: const Text("START INVESTIGATION"),
            )
          ],
        ),
      ),
    );
  }
}

/// ================= GAME SCREEN =================

class CrimeGame extends StatefulWidget {
  const CrimeGame({super.key});

  @override
  State<CrimeGame> createState() => _CrimeGameState();
}

class _CrimeGameState extends State<CrimeGame> {
  int level = 0;

  final List<Map<String, dynamic>> levels = [
    {
      "question": "LEVEL 1:\nA body lies in a locked room. No forced entry.\nWhat do you inspect first?",
      "correct": 2,
      "options": [
        "Check the windows",
        "Inspect the body immediately",
        "Examine the door lock carefully",
        "Call backup instantly",
        "Leave the scene"
      ]
    },
    {
      "question": "LEVEL 2:\nA bloody knife is found. What’s next?",
      "correct": 3,
      "options": [
        "Throw it in evidence bag immediately",
        "Touch it with bare hands",
        "Ignore it",
        "Check for fingerprints",
        "Clean it"
      ]
    },
    {
      "question": "LEVEL 3:\nSecurity footage is corrupted.\nWhat do you do?",
      "correct": 1,
      "options": [
        "Destroy the system",
        "Recover deleted backup files",
        "Ignore cameras",
        "Blame security",
        "Leave station"
      ]
    },
    {
      "question": "LEVEL 4:\nThe suspect has no alibi.\nYour move?",
      "correct": 4,
      "options": [
        "Arrest immediately",
        "Threaten them",
        "Release them",
        "Ignore inconsistencies",
        "Cross-check phone records"
      ]
    },
    {
      "question": "LEVEL 5:\nFinal clue: A hidden message under UV light.\nWhat now?",
      "correct": 0,
      "options": [
        "Decode the message",
        "Ignore it",
        "Erase it",
        "Burn evidence",
        "Leave scene"
      ]
    },
  ];

  void checkAnswer(int selectedIndex) {
    if (selectedIndex == levels[level]["correct"]) {
      if (level == levels.length - 1) {
        showWinDialog();
      } else {
        setState(() {
          level++;
        });
      }
    } else {
      showFailDialog();
    }
  }

  void showFailDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text("❌ Wrong Move",
            style: TextStyle(color: Colors.red)),
        content: const Text(
          "You compromised the crime scene.\nInvestigation Restarted.",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                level = 0;
              });
            },
            child: const Text("Restart",
                style: TextStyle(color: Colors.red)),
          )
        ],
      ),
    );
  }

  void showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text("🕵️ Case Solved",
            style: TextStyle(color: Colors.green)),
        content: const Text(
          "You successfully solved all crime levels.\nBrilliant detective mind.",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Back to Dashboard",
                style: TextStyle(color: Colors.green)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var currentLevel = levels[level];

    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Crime Level ${level + 1}/5"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              currentLevel["question"],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            for (int i = 0; i < currentLevel["options"].length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () => checkAnswer(i),
                  child: Text(
                    currentLevel["options"][i],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
