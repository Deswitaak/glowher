import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SleepTrackerScreen extends StatefulWidget {
  const SleepTrackerScreen({super.key});

  @override
  State<SleepTrackerScreen> createState() => _SleepTrackerScreenState();
}

class _SleepTrackerScreenState extends State<SleepTrackerScreen> {
  final TextEditingController sleepController = TextEditingController();

  double sleepHours = 0;

  String getSleepInsight() {
    if (sleepHours <= 0) {
      return "";
    }

    if (sleepHours < 5) {
      return "⚠️ You are severely sleep deprived. Lack of sleep may affect focus, mood, and overall health.";
    }

    if (sleepHours < 7) {
      return "😴 You are ${(8 - sleepHours).toStringAsFixed(1)} hours short of the recommended sleep duration. Try sleeping earlier tonight.";
    }

    if (sleepHours < 8) {
      return "🌙 Almost there! A little more sleep could improve your recovery and energy.";
    }

    if (sleepHours <= 9) {
      return "✨ Excellent! You reached the recommended sleep duration for healthy recovery.";
    }

    return "💜 Great recovery! Your body had plenty of time to rest and recharge.";
  }

  Future<void> saveSleep() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) return;

    await FirebaseFirestore.instance.collection('users').doc(uid).update({
      'sleepHours': sleepHours,
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sleep data saved successfully 😴')),
    );
  }

  @override
  void dispose() {
    sleepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAFB),

      appBar: AppBar(
        title: const Text('Sleep Tracker 😴'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 10),

              const Text(
                "Track Your Sleep 🌙",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                "Record your sleep duration and receive personalized wellness insights.",
                style: TextStyle(color: Colors.grey, height: 1.5),
              ),

              const SizedBox(height: 30),

              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(24),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    TextField(
                      controller: sleepController,

                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),

                      onChanged: (value) {
                        setState(() {
                          sleepHours = double.tryParse(value) ?? 0;
                        });
                      },

                      decoration: InputDecoration(
                        labelText: "Sleep Hours",

                        hintText: "Example: 7.5",

                        prefixIcon: const Icon(Icons.bedtime),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        onPressed: sleepHours <= 0 ? null : saveSleep,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF8FAB),

                          padding: const EdgeInsets.symmetric(vertical: 16),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        child: const Text(
                          "Save Sleep",

                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              if (sleepHours > 0)
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F2FF),

                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Row(
                        children: [
                          Text("💡", style: TextStyle(fontSize: 22)),

                          SizedBox(width: 8),

                          Text(
                            "Sleep Insight",

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Text(
                        getSleepInsight(),

                        style: const TextStyle(fontSize: 15, height: 1.6),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 20),

              if (sleepHours > 0)
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF0F5),

                    borderRadius: BorderRadius.circular(24),
                  ),

                  child: Column(
                    children: [
                      const Text(
                        "Today's Sleep",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "${sleepHours.toStringAsFixed(1)} Hours",

                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
