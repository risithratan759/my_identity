import 'package:flutter/material.dart';

class CommitmentPage extends StatefulWidget {
  @override
  _CommitmentPageState createState() => _CommitmentPageState();
}

class _CommitmentPageState extends State<CommitmentPage>
    with SingleTickerProviderStateMixin {
  List<String> commitments = [
    "Wake up @ 4.29 AM.",
    "Study Flutter and AI.",
    "Exercise.",
    "Guitar Play.",
    "Swimming.",
    "Listen Motivational Speech.",
    "Meditation.",
    "Office Work.",
    "Work on Youtube Channel",
    "Daily Expense calculation.",
    "Next Day plan.",
    "Diary.",
    "30 mins Digital free thinking.",
    "No phone (11 AM to 8 PM).",
    "Read Book before sleep.",
    "Raisa School pick up.",
    "Future plan.",
  ];

  late List<bool> isChecked;
  late List<bool> isExpanded;

  @override
  void initState() {
    super.initState();
    isChecked = List<bool>.filled(commitments.length, false);
    isExpanded = List<bool>.filled(commitments.length, false);
  }

  // Edit popup
  void editText(int index) {
    final controller = TextEditingController(text: commitments[index]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Edit Commitment"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
              border: OutlineInputBorder(), hintText: "Update text"),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  commitments[index] = controller.text.trim();
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }

  double get progress =>
      isChecked.where((e) => e).length / commitments.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade800,
      appBar: AppBar(
        title: const Text("My Daily Commitment"),
        backgroundColor: Colors.blue.shade900,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Progress Bar
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 12,
                backgroundColor: Colors.white24,
                valueColor:
                    AlwaysStoppedAnimation<Color>(Colors.greenAccent),
              ),
            ),

            const SizedBox(height: 15),

            Column(
              children: List.generate(commitments.length, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade500,
                        Colors.blue.shade800,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(0, 4),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Checkbox(
                          value: isChecked[index],
                          onChanged: (v) {
                            setState(() {
                              isChecked[index] = v ?? false;
                            });
                          },
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                        ),
                        title: Text(
                          "${index + 1}. ${commitments[index]}",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            decoration: isChecked[index]
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                icon: const Icon(Icons.edit, color: Colors.white),
                                onPressed: () => editText(index)),
                            IconButton(
                                icon: Icon(
                                  isExpanded[index]
                                      ? Icons.expand_less
                                      : Icons.expand_more,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isExpanded[index] = !isExpanded[index];
                                  });
                                }),
                          ],
                        ),
                      ),

                      // Expandable Details
                      AnimatedSize(
                        duration: const Duration(milliseconds: 250),
                        child: isExpanded[index]
                            ? Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Text(
                                  "- Details about: ${commitments[index]}",
                                  style: const TextStyle(
                                      color: Colors.white70, height: 1.4),
                                ),
                              )
                            : const SizedBox(),
                      ),
                    ],
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
