import 'dart:math';
import 'package:SaudiDay/core/configs/theme/app_colors.dart';
import 'package:SaudiDay/core/configs/theme/custom_text.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';

class LeaderCard extends StatefulWidget {
  final String imagePath;
  final List<String> quotes;

  const LeaderCard({super.key, required this.imagePath, required this.quotes});

  @override
  State<LeaderCard> createState() => _LeaderCardState();
}

class _LeaderCardState extends State<LeaderCard> {
  late String randomQuote;

  @override
  void initState() {
    super.initState();
    randomQuote = getRandomQuote();
  }

  String getRandomQuote() {
    final random = Random();
    return widget.quotes[random.nextInt(widget.quotes.length)];
  }

  void refreshQuote() {
    setState(() {
      randomQuote = getRandomQuote();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 25),
      child: FlipCard(
        direction: FlipDirection.HORIZONTAL,
        onFlip: refreshQuote,
        front: Container(
          height: 220,
          width: 230,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(2, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(widget.imagePath, fit: BoxFit.cover),
          ),
        ),
        back: Container(
          height: 220,
          width: 230,
          decoration: BoxDecoration(
            color:  Theme.of(context).brightness == Brightness.dark
                    ? AppColors.accent
                    : AppColors.lightContainer,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(2, 4),
              ),
            ],
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: CustomText(
                text: randomQuote,
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.darkContainer
                    : AppColors.secondary,
                fontSize: 20,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center, 
              ),
            ),
          ),
        ),
      ),
    );
  }
}
