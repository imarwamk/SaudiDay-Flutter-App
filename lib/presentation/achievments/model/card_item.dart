import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';

class CardItem {
  final String image;
  final String title;
  final String description;
  final GlobalKey<FlipCardState> flipKey = GlobalKey<FlipCardState>();
  bool isFaceUp = false;

  CardItem({
    required this.image,
    required this.title,
    required this.description,
  });
}
