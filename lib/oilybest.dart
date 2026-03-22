import 'package:flutter/material.dart';

class OilyBestIngredientsScreen extends StatelessWidget {
  const OilyBestIngredientsScreen({super.key});

  Widget buildIngredientCard({
    required String name,
    required String benefit,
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
                  benefit,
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
                  "Oily Skin - Best Ingredients",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink.shade600,
                  ),
                ),

                const SizedBox(height: 20),

                buildIngredientCard(
                  name: "Salicylic Acid (BHA)",
                  benefit:
                  "Unclogs pores, controls excess oil, reduces acne and blackheads.",
                  icon: Icons.science_outlined,
                ),

                buildIngredientCard(
                  name: "Niacinamide",
                  benefit:
                  "Regulates sebum production, minimizes pores, reduces redness.",
                  icon: Icons.spa_outlined,
                ),

                buildIngredientCard(
                  name: "Zinc PCA",
                  benefit:
                  "Controls oil production and prevents acne-causing bacteria growth.",
                  icon: Icons.health_and_safety_outlined,
                ),

                buildIngredientCard(
                  name: "Hyaluronic Acid",
                  benefit:
                  "Provides lightweight hydration without making skin greasy.",
                  icon: Icons.water_drop_outlined,
                ),

                buildIngredientCard(
                  name: "Clay (Kaolin/Bentonite)",
                  benefit:
                  "Absorbs excess oil and deeply cleans pores.",
                  icon: Icons.face_outlined,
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