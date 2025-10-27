import 'package:SaudiDay/data/model/song.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class PlayListProvider extends ChangeNotifier {
  final List<Song> _playlist = [
    Song(
      songName: "انت ملك ",
      artistName: " رابح صقر",
      SongImage: "assets/item_img/entamalik.jpg",
      audioPath: "entamalik.mp3",
    ),
    Song(
      songName: " يا دار ",
      artistName: " رابح صقر",
      SongImage: "assets/item_img/yadar.jpg",
      audioPath: "entamalik.mp3",
    ),
    Song(
      songName: "عاش سلمان  ",
      artistName: " راشد الماجد",
      SongImage: "assets/item_img/ashsalman.jpg",
      audioPath: "entamalik.mp3",
    ),
    Song(
      songName: "يا محمد",
      artistName: "راشد الماجد",
      SongImage: "assets/item_img/ymohammed.jpg",
      audioPath: "yaMohammed.mp3",
    ),

    Song(
      songName: " عاشقينك",
      artistName: " راشد الماجد",
      SongImage: "assets/item_img/ashgink.jpg",
      audioPath: "yaMohammed.mp3",
    ),
  ];

  int? _currentSongIndex;

  final AudioPlayer _audioPlayer = AudioPlayer();

  Duration _currentDuration = Duration.zero;
  Duration _totalDuration = Duration.zero;

  PlayListProvider() {
    listeToDuration();
  }

  bool _isPlaing = false;

  void play() async {
    final String path = _playlist[_currentSongIndex!].audioPath;
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource("audio/$path"));
    _isPlaing = true;
    notifyListeners();
  }

  void pause() async {
    await _audioPlayer.pause();
    _isPlaing = false;
    notifyListeners();
  }

  void resume() async {
    await _audioPlayer.resume();
    _isPlaing = true;
    notifyListeners();
  }

  void pauseOrResume() async {
    if (_isPlaing) {
      pause();
    } else {
      resume();
    }
    notifyListeners();
  }

  void seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  void playNextSong() {
    if (_currentSongIndex != null) {
      if (_currentSongIndex! < _playlist.length - 1) {
        currentSongIndex = _currentSongIndex! + 1;
      } else {
        currentSongIndex = 0;
      }
    }
  }

  void playPreviousSong() async {
    if (_currentDuration.inSeconds > 2) {
      seek(Duration.zero);
    } else {
      if (_currentSongIndex! > 0) {
        currentSongIndex = _currentSongIndex! - 1;
      } else {
        currentSongIndex = _playlist.length - 1;
      }
    }
  }

  void listeToDuration() {
    _audioPlayer.onDurationChanged.listen((newDuration) {
      _totalDuration = newDuration;
      notifyListeners();
    });

    _audioPlayer.onPositionChanged.listen((newPosition) {
      _currentDuration = newPosition;
      notifyListeners();
    });

    _audioPlayer.onPlayerComplete.listen((event) {
      playNextSong();
    });
  }

  List<Song> get playlist => _playlist;
  int? get currentSongIndex => _currentSongIndex;
  bool get isPlaying => _isPlaing;
  Duration get currentDuration => _currentDuration;
  Duration get totalDuration => _totalDuration;


  set currentSongIndex(int? newIndex) {
    _currentSongIndex = newIndex;
    

    if(newIndex != null){
      play();
    }
    notifyListeners();
  }
}
