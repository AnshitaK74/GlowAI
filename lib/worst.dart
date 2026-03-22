import 'package:flutter/material.dart';

class SensitiveWorstIngredientsScreen extends StatelessWidget {
  const SensitiveWorstIngredientsScreen({super.key});

  Widget buildIngredientCard({
    required String name,
    required String effect,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.pink.shade200,
            Colors.pink.shade100,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 15,
            color: Colors.pink.withOpacity(0.25),
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 30, color: Colors.white),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  effect,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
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
              Color(0xFFFFE4EC),
              Color(0xFFFFC1D6),
              Color(0xFFFFE4EC),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [

                const SizedBox(height: 20),

                Text(
                  "Sensitive Skin - Worst Ingredients",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink.shade600,
                  ),
                ),

                const SizedBox(height: 20),

                buildIngredientCard(
                  name: "Alcohol",
                  effect: "Dries skin and increases irritation, redness, and sensitivity.",
                  icon: Icons.warning_amber_outlined,
                ),

                buildIngredientCard(
                  name: "Fragrance / Parfum",
                  effect: "Can trigger allergic reactions and irritate sensitive skin.",
                  icon: Icons.warning_amber_outlined,
                ),

                buildIngredientCard(
                  name: "Essential Oils (High Concentration)",
                  effect: "May cause redness, stinging, or inflammation.",
                  icon: Icons.face_retouching_natural_outlined,
                ),

                buildIngredientCard(
                  name: "Sodium Lauryl Sulfate (SLS)",
                  effect: "Harsh cleanser that strips natural oils, worsening dryness and sensitivity.",
                  icon: Icons.health_and_safety_outlined,
                ),

                buildIngredientCard(
                  name: "Exfoliating Acids (Strong AHA/BHA)",
                  effect: "Can over-exfoliate, causing irritation or micro-tears in sensitive skin.",
                  icon: Icons.science_outlined,
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}