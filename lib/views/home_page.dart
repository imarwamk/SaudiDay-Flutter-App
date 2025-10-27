import 'package:SaudiDay/core/configs/theme/cusotm_background.dart';
import 'package:SaudiDay/presentation/choose_mode/pages/choose_mode.dart';
import 'package:SaudiDay/presentation/splash/widgets/banner_widgets.dart';
import 'package:SaudiDay/presentation/splash/widgets/card_widgets.dart';
import 'package:SaudiDay/presentation/splash/widgets/leader_quotes.dart';
import 'package:flutter/material.dart';



class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ImageBg(child: 
      SingleChildScrollView(
        child: Expanded(child: 
        Column(
          children: [
            NationalBanner(),
            CardWidgets(),
            SizedBox(height: 50),
            LeaderQuotes(),
            ChooseMode(),
          ],
        )),
      )),
    );
  }
}
