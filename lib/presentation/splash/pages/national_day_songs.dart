import 'package:SaudiDay/core/configs/theme/app_colors.dart';
import 'package:SaudiDay/data/providers/audio_player_provider.dart';
import 'package:SaudiDay/presentation/splash/widgets/glass_screen.dart';
import 'package:SaudiDay/presentation/splash/widgets/text_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SongPage extends StatelessWidget {
  const SongPage({super.key});

  String formatTime(Duration duration) {
    String twoDigitSeconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    String formatedTime = "${duration.inMinutes}:$twoDigitSeconds";
    return formatedTime;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PlayListProvider>(
      builder: (context, value, child) {
        final playlist = value.playlist;
        final currentSong = playlist[value.currentSongIndex ?? 0];
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            child: Column(
              children: [
                GlassScreen(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  currentSong.SongImage,
                                  height: 50,
                                ),
                              ),
                              SizedBox(width: 15),
                              Column(
                                children: [
                                  TextWidgets.heading(
                                    currentSong.songName,
                                    Colors.white,
                                  ),
                                  TextWidgets.bodyText(
                                    currentSong.artistName,
                                    Colors.white,
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              formatTime(value.currentDuration),
                              style: const TextStyle(color: Colors.white),
                            ),
                            Expanded(
                              child: SliderTheme(
                                data: SliderTheme.of(context).copyWith(
                                  thumbShape: const RoundSliderThumbShape(
                                    enabledThumbRadius: 0,
                                  ),
                                ),
                                child: Slider(
                                  activeColor: Theme.of(context).brightness == Brightness.dark ? AppColors.accent : AppColors.secondary,
                                  min: 0,
                                  max: value.totalDuration.inSeconds.toDouble(),
                                  value: value.currentDuration.inSeconds
                                      .clamp(0, value.totalDuration.inSeconds)
                                      .toDouble(),
                                  onChanged: (_) {},
                                  onChangeEnd: (double pos) {
                                    value.seek(Duration(seconds: pos.toInt()));
                                  },
                                ),
                              ),
                            ),
                            Text(
                              formatTime(value.totalDuration),
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: value.playNextSong,
                                child: Icon(
                                  Icons.skip_next,
                                  size: 30,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: value.pauseOrResume,
                                child: Icon(
                                  value.isPlaying
                                      ? Icons.pause
                                      : Icons.play_arrow,
                                  size: 60,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: value.playPreviousSong,
                                child: Icon(
                                  Icons.skip_previous,
                                  size: 30,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
