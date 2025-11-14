import 'package:flutter/material.dart';

class GoalsPage extends StatelessWidget {
  final List<String> goals = [
    "Master on Communication.",
    "Work on Flutter and AI",
    "1 billion subscriber of my youtube channel'Positive Believe",
    "My own Company 'R &M ",
    "Win gold medels in under water fin swimming @ national level.",
    "Visit Different Countries every year",
    "Become an expert in guitar.",
    "Own business set up at Jhargram(Swimming pool,banquet hall,resort,and sports shop)",
    "Give my daughter the best future.",
    "MP @ 45 age",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade900,
      appBar: AppBar(
        title: const Text("My Goals"),
        backgroundColor: Colors.blue.shade900,
      ),

      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: goals.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white30, width: 1),
                      boxShadow: const [
                        BoxShadow(
                            color: Colors.black45,
                            blurRadius: 6,
                            offset: Offset(0, 4))
                      ],
                    ),
                    child: Text(
                      "${index + 1}. ${goals[index]}",
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          height: 1.4,
                          fontWeight: FontWeight.bold),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
