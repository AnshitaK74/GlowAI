import 'package:flutter/material.dart';

class DryBestIngredientsScreen extends StatelessWidget {
  const DryBestIngredientsScreen({super.key});

  Widget buildIngredientCard({
    required String name,
    required String benefit,
    required IconData icon,
    required double iconSize,
    required double titleFontSize,
    required double benefitFontSize,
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
                  benefit,
                  style: TextStyle(
                    fontSize: benefitFontSize,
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
    // Get screen dimensions
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // Define responsive sizes
    final iconSize = screenWidth * 0.08; // icon 8% of screen width
    final titleFontSize = screenWidth * 0.045; // 4.5% of screen width
    final benefitFontSize = screenWidth * 0.035; // 3.5% of screen width
    final paddingSize = screenWidth * 0.045; // padding relative to width
    final marginVertical = screenHeight * 0.015; // vertical margin relative to height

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

                SizedBox(height: screenHeight * 0.03), // top spacing

                Text(
                  "Dry Skin - Best Ingredients",
                  style: TextStyle(
                    fontSize: screenWidth * 0.055,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink.shade600,
                  ),
                ),

                SizedBox(height: screenHeight * 0.03),

                buildIngredientCard(
                  name: "Hyaluronic Acid",
                  benefit: "Provides deep hydration and retains moisture in dry skin.",
                  icon: Icons.water_drop_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  benefitFontSize: benefitFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                buildIngredientCard(
                  name: "Glycerin",
                  benefit: "Acts as a humectant, pulling water into the skin for softness.",
                  icon: Icons.science_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  benefitFontSize: benefitFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                buildIngredientCard(
                  name: "Ceramides",
                  benefit: "Strengthens skin barrier and prevents water loss.",
                  icon: Icons.health_and_safety_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  benefitFontSize: benefitFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                buildIngredientCard(
                  name: "Squalane",
                  benefit: "Lightweight oil that hydrates without clogging pores.",
                  icon: Icons.spa_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  benefitFontSize: benefitFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                buildIngredientCard(
                  name: "Shea Butter",
                  benefit: "Rich emollient that nourishes and soothes dry, flaky skin.",
                  icon: Icons.face_outlined,
                  iconSize: iconSize,
                  titleFontSize: titleFontSize,
                  benefitFontSize: benefitFontSize,
                  paddingSize: paddingSize,
                  marginVertical: marginVertical,
                ),

                SizedBox(height: screenHeight * 0.03), // bottom spacing
              ],
            ),
          ),
        ),
      ),
    );
  }
}