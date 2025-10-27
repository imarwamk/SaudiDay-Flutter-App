import '../model/card_item.dart';

class AchievementsController {
  final List<CardItem> cards;
  int? selectedIndex;

  AchievementsController({required this.cards});

  void onCardTap(int index) {
    final tapped = cards[index];

    if (selectedIndex == index) {
      tapped.flipKey.currentState?.toggleCard();
      tapped.isFaceUp = false;
      selectedIndex = null;
      return;
    }

    if (selectedIndex != null) {
      final prev = cards[selectedIndex!];
      prev.flipKey.currentState?.toggleCard();
      prev.isFaceUp = false;
    }

    tapped.flipKey.currentState?.toggleCard();
    tapped.isFaceUp = true;
    selectedIndex = index;
  }
}
