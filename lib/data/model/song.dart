import 'package:SaudiDay/core/configs/theme/app_colors.dart';
import 'package:SaudiDay/core/configs/theme/cusotm_background.dart';
import 'package:SaudiDay/data/providers/audio_player_provider.dart';
import 'package:SaudiDay/presentation/splash/pages/national_day_songs.dart';
import 'package:SaudiDay/presentation/splash/widgets/appbar/app_bar.dart';
import 'package:SaudiDay/presentation/splash/widgets/glass_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Song {
  final String songName;
  final String artistName;
  final String SongImage;
  final String audioPath;

  Song({
    required this.songName,
    required this.artistName,
    required this.SongImage,
    required this.audioPath,
  });
}

class SongsList extends StatefulWidget {
  const SongsList({super.key});

  @override
  State<SongsList> createState() => _SongsListState();
}

class _SongsListState extends State<SongsList> {
  late final PlayListProvider playListProvider;

  @override
  void initState() {
    super.initState();
    playListProvider = Provider.of<PlayListProvider>(context, listen: false);
  }

  void playSong(int index) {
    playListProvider.currentSongIndex = index;
    playListProvider.play();
  }

  String formatTime(Duration duration) {
    String twoDigitSeconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    return "${duration.inMinutes}:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'الأغاني الوطنية'),
      body: Consumer<PlayListProvider>(
        builder: (context, value, child) {
          final playlist = value.playlist;
          return ImageBg(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: playlist.length,
                        itemBuilder: (context, index) {
                          final song = playlist[index];
                          return GlassScreen(
                            child: ListTile(
                              leading: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${index + 1} ',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontSize: 19,
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      song.SongImage,
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                              title: Text(song.songName, style: TextStyle(color: Theme.of(context).brightness == Brightness.dark ? AppColors.accent : AppColors.accent, fontWeight: FontWeight.bold, fontSize: 25)),
                              subtitle: Text(song.artistName, style: TextStyle(color: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.white60, fontWeight: FontWeight.bold, fontSize: 14)),
                              onTap: () => playSong(index),
                            ),
                          );
                        },
                      ),
                    ),
                    if (value.currentSongIndex != null) SongPage(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
