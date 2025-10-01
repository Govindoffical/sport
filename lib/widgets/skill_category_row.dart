import 'package:flutter/material.dart';
import '../models/skill.dart';
import 'skill_card.dart';

class SkillCategoryRow extends StatelessWidget {
  final List<Skill> skills;
  final Color cardColor;
  final Color textColor;

  const SkillCategoryRow({
    Key? key,
    required this.skills,
    required this.cardColor,
    required this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180, // Fixed height for the horizontal list
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        // Add padding to the start and end of the list
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: skills.length,
        itemBuilder: (context, index) {
          // Pass the theme colors down to each SkillCard
          return SkillCard(
            skill: skills[index],
            cardColor: cardColor,
            textColor: textColor,
          );
        },
      ),
    );
  }
}
