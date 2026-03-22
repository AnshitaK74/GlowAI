import 'package:flutter/material.dart';
import 'package:untitled4/ai%20first.dart';
import 'package:untitled4/airoutine.dart';
import 'package:untitled4/ingredients.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildPanel({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                blurRadius: 20,
                color: Colors.pink.withOpacity(0.25),
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 42, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFEEF2),
              Color(0xFFFFD6E0),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Text(
                "AI Skincare Advisor",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink.shade600,
                ),
              ),
              const SizedBox(height: 10),

              // 🔥 FULL SCREEN PANELS
              Expanded(
                child: Column(
                  children: [
                    buildPanel(
                      icon: Icons.science_outlined,
                      title: "Skin Ingredients",
                      subtitle: "Best & worst ingredients",
                      colors: [
                        Colors.pink.shade300,
                        Colors.pink.shade200,
                      ],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SkinTypeScreen(),
                          ),
                        );
                      },
                    ),

                    buildPanel(
                      icon: Icons.spa_outlined,
                      title: "AI Routine",
                      subtitle: "Routine based on skin type",
                      colors: [
                        Colors.pink.shade400,
                        Colors.pink.shade300,
                      ],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => aifirst(), // replace ss() with your actual AI Routine screen
                          ),
                        );
                      },
                    ),

                    buildPanel(
                      icon: Icons.notifications_active_outlined,
                      title: "Reminders",
                      subtitle: "Daily skincare notifications",
                      colors: [
                        Colors.pink.shade200,
                        Colors.pink.shade100,
                      ],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ss(), // replace ss() with your actual Reminders screen
                          ),
                        );
                      },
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