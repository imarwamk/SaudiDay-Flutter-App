import 'dart:async';
import 'dart:math';
import 'package:SaudiDay/core/configs/theme/app_colors.dart';
import 'package:SaudiDay/data/model/image_list.dart';
import 'package:SaudiDay/presentation/splash/widgets/glass_screen.dart';
import 'package:flutter/material.dart';

class LeaderQuotes extends StatefulWidget {
  const LeaderQuotes({super.key});

  @override
  State<LeaderQuotes> createState() => _LeaderQuotesState();
}

class _LeaderQuotesState extends State<LeaderQuotes> {
  final PageController _controller = PageController();
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (Timer timer) {
      if (_currentPage < imageData.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _controller.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  String getRandomQuote(List<String> quotes) {
    final random = Random();
    return quotes[random.nextInt(quotes.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              imageData.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
                height: 10,
                width: _currentPage == index ? 30 : 10,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkContainer
                            : AppColors.secondary
                      : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 230,
            child: PageView.builder(
              controller: _controller,
              itemCount: imageData.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final promo = imageData[index];
                final quote = getRandomQuote(
                  List<String>.from(promo["quotes"]),
                );
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: GlassScreen(
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Image.asset(
                                promo["path"],
                                width: 130,
                                height: 130,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Text(
                                  quote,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w400,
                                    height: 1.9,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
