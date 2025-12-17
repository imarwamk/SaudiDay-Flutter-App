import 'package:SaudiDay/data/model/song.dart';
import 'package:SaudiDay/presentation/achievments/pages/achievements_cards_page.dart';
import 'package:SaudiDay/presentation/splash/widgets/glass_screen.dart';
import 'package:flutter/material.dart';

class CardWidgets extends StatelessWidget {
  const CardWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 30),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SongsList()),
              );
            },
            child: GlassScreen(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset("assets/item_img/Group 55 (1).png", width: 130,height: 130,)),
              ),
                ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 30),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AchievementsCardsPage()),
              );
            },
            child: GlassScreen(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset("assets/item_img/icons8-achievements-64 2.png", width: 130,height: 130,)),
              ),
                ),
          ),
        ),
      ],
    );
  }
}
