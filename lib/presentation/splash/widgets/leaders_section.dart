import 'package:SaudiDay/data/model/image_list.dart';
import 'package:SaudiDay/presentation/splash/widgets/leader_card.dart';
import 'package:flutter/material.dart';

class LeadersSection extends StatelessWidget {
  const LeadersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: imageData.map((item) {
          return LeaderCard(
            imagePath: item["path"],
            quotes: List<String>.from(item["quotes"]),
          );
        }).toList(),
        ),
      ),
    );
  }
}


