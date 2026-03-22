import 'package:flutter/material.dart';

class OilyWorstIngredientsScreen extends StatelessWidget {
  const OilyWorstIngredientsScreen({super.key});

  Widget buildIngredientCard({
    required String name,
    required String reason,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.pink.shade200, // same as best ingredients
            Colors.pink.shade100, // same as best ingredients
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
                  reason,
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
              Color(0xFFFFEEF2),
              Color(0xFFFFD6E0),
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
                  "Oily Skin - Worst Ingredients",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink.shade600,
                  ),
                ),

                const SizedBox(height: 20),

                buildIngredientCard(
                  name: "Coconut Oil",
                  reason:
                  "Highly comedogenic, can clog pores and worsen acne.",
                  icon: Icons.warning_amber_outlined,
                ),

                buildIngredientCard(
                  name: "Lanolin",
                  reason:
                  "Heavy oil, may cause breakouts in oily skin types.",
                  icon: Icons.warning_amber_outlined,
                ),

                buildIngredientCard(
                  name: "Mineral Oil",
                  reason:
                  "Occlusive ingredient, traps sebum and increases greasiness.",
                  icon: Icons.warning_amber_outlined,
                ),

                buildIngredientCard(
                  name: "Petrolatum",
                  reason:
                  "Can block pores and worsen oily skin conditions.",
                  icon: Icons.warning_amber_outlined,
                ),

                buildIngredientCard(
                  name: "Algae Extract (High Viscosity)",
                  reason:
                  "Thick extracts can feel heavy and increase oiliness.",
                  icon: Icons.warning_amber_outlined,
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