import 'package:flutter/material.dart';

class DryWorstIngredientsScreen extends StatelessWidget {
  const DryWorstIngredientsScreen({super.key});

  Widget buildIngredientCard({
    required String name,
    required String effect,
    required IconData icon,
    required double iconSize,
    required double titleFontSize,
    required double effectFontSize,
    required double paddingSize,
    required double marginVertical,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: marginVertical),
      padding: EdgeInsets.all(paddingSize),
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
          Icon(icon, size: iconSize, color: Colors.white),
          SizedBox(width: paddingSize * 0.8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: paddingSize * 0.3),
                Text(
                  effect,
                  style: TextStyle(
                    fontSize: effectFontSize,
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
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    final iconSize = screenWidth * 0.08;        // 8% of width
    final titleFontSize = screenWidth * 0.045;  // 4.5% of width
    final effectFontSize = screenWidth * 0.035; // 3.5% of width
    final paddingSize = screenWidth * 0.045;   // padding relative to width
    final marginVertical = screenHeight * 0.015; // vertical margin relative to height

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
                SizedBox(height: screenHeight * 0.03),

                Text(
                  "Dry Skin - Worst Ingredients",
                  style: TextStyle(
                    fontSize: screenWidth * 0.055,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink.shade600,
                  ),
                ),

                SizedBox(height: screenHeight * 0.03),

                buildIngredientCard(
                  name: "Alcohol",
                  effect: "Dries out the skin, strips natural oils, increases irritation.",
                  icon: Icons.warning_amber_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  effectFontSize: effectFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                buildIngredientCard(
                  name: "Sulfates (SLS/SLES)",
                  effect: "Harsh detergents that remove essential moisture from the skin.",
                  icon: Icons.warning_amber_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  effectFontSize: effectFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                buildIngredientCard(
                  name: "Fragrance",
                  effect: "Can cause dryness, irritation, and allergic reactions.",
                  icon: Icons.face_retouching_natural_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  effectFontSize: effectFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                buildIngredientCard(
                  name: "Benzoyl Peroxide",
                  effect: "Over-drying if used excessively, may cause redness or peeling.",
                  icon: Icons.health_and_safety_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  effectFontSize: effectFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                buildIngredientCard(
                  name: "Exfoliating Acids (AHA/BHA) in High Concentration",
                  effect: "Can over-exfoliate and worsen dryness for dry skin types.",
                  icon: Icons.science_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  effectFontSize: effectFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                SizedBox(height: screenHeight * 0.03),
              ],
            ),
          ),
        ),
      ),
    );
  }
}