
import 'package:flutter/material.dart';

class Statemanegement extends StatefulWidget {
  const Statemanegement({super.key});

  @override
  State<Statemanegement> createState() =>
      _StatemanegementState();
}

class _StatemanegementState extends State<Statemanegement> {

  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("State"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("State Management"),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              "$count",
              style: const TextStyle(fontSize: 30),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (count < 20) {
                      setState(() {
                        count = count + 1;
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Count has reached 20. You cannot increase it now.",
                          ),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
