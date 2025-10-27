import 'package:SaudiDay/core/configs/theme/cusotm_background.dart';
import 'package:SaudiDay/presentation/splash/widgets/appbar/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';

import '../data/achievements_data.dart';
import '../logic/achievements_controller.dart';

class AchievementsCardsPage extends StatefulWidget {
  const AchievementsCardsPage({super.key});

  @override
  State<AchievementsCardsPage> createState() => _AchievementsCardsPageState();
}

class _AchievementsCardsPageState extends State<AchievementsCardsPage> {
  late AchievementsController controller;

  @override
  void initState() {
    super.initState();
    controller = AchievementsController(cards: achievementsList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "إنجازات المملكة"),
      body: BackgroundApp(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
          child: GridView.builder(
            itemCount: controller.cards.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 3,
            ),
            itemBuilder: (context, index) {
              final card = controller.cards[index];
              return GestureDetector(
                onTap: () {
                  setState(() => controller.onCardTap(index));
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: FlipCard(
                      key: card.flipKey,
                      flipOnTouch: false,
                      direction: FlipDirection.HORIZONTAL,
                      front: _buildFront(card.title),
                      back: _buildBack(card.image, card.description),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFront(String title) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.white70,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage("assets/item_img/Group 47 (1).png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
            shadows: [Shadow(blurRadius: 6, color: Colors.black87, offset: Offset(4, -4))],
          ),
        ),
      ),
    );
  }

  Widget _buildBack(String image, String description) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: image.isNotEmpty
            ? DecorationImage(image: AssetImage(image), fit: BoxFit.cover)
            : null,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.black.withOpacity(0.45),
        ),
        padding: const EdgeInsets.all(12),
        child: Center(
          child: Text(
            description,
            style: const TextStyle(color: Colors.white70, fontSize: 25),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
