import 'package:flutter/material.dart';

class aifirst extends StatefulWidget {
  const aifirst({super.key});

  @override
  State<aifirst> createState() => _aifirstState();
}

class _aifirstState extends State<aifirst> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(

        /// Gradient Background
        decoration: BoxDecoration(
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
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [

                /// HEADER
                Text(
                  "Personalized Skincare",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink.shade600,
                  ),
                ),

                SizedBox(height: 20),

                /// CONTENT
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [

                        sectionCard(
                          "Skin Type",
                          ["Oily", "Dry", "Sensitive"],
                        ),

                        sectionCard(
                          "Main Concern",
                          ["Acne", "Pigmentation", "Dullness"],
                        ),

                        sectionCard(
                          "Climate",
                          ["Hot", "Normal", "Cold"],
                        ),
                      ],
                    ),
                  ),
                ),

                /// BUTTON
                SizedBox(height: 10),

                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.shade200,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      )
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink.shade400,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Generate Routine",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// GLASS CARD
  Widget sectionCard(String title, List<String> items) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// TITLE
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.pink.shade600,
            ),
          ),

          SizedBox(height: 12),

          /// CHIPS
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((e) => chip(e)).toList(),
          ),
        ],
      ),
    );
  }

  /// CHIP (UI enhanced)
  Widget chip(String text, {Color? textColor}) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFFFD6E0),
            Color(0xFFFFB6C1),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor ?? Colors.pink.shade600, // default
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}