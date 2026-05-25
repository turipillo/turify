// lib/models/playlist_provider.dart
import 'package:audioplayers/audioplayers.dart'; 
import 'package:flutter/material.dart'; 
import 'song.dart'; 

class PlaylistProvider extends ChangeNotifier { 
  final List<Song> _playlist = [ 
    Song(
      songName: "Me flipa'",
      artistName: "GRECAS",
      albumArtImagePath: "assets/images/me flipa.jpg",
      audioPath: "audio/Me flipa.mp3",
    ), 
    Song(
      songName: "Romario",
      artistName: "GRECAS",
      albumArtImagePath: "assets/images/romarioo.webp",
      audioPath: "audio/romario.mp3",
    ), 
    Song( 
      songName: "X5",
      artistName: "GRECAS",
      albumArtImagePath: "assets/images/x55.jpg",
      audioPath: "audio/x5.mp3",
    ), 
  ]; 

  int? _currentSongIndex; 

  List<Song> get playlist => _playlist; 

  int? get currentSongIndex => _currentSongIndex; 

  bool get isPlaying => _isPlaying; 

  Duration get currentDuration => _currentDuration; 
  Duration get totalDuration => _totalDuration; 

  set currentSongIndex(int? newIndex) { 
    _currentSongIndex = newIndex; 
    if (newIndex != null) { 
      play(); 
    } 
    notifyListeners(); 
  } 

  final AudioPlayer _audioPlayer = AudioPlayer(); 

  Duration _currentDuration = Duration.zero; 
  Duration _totalDuration = Duration.zero; 

  bool _isPlaying = false; 

  PlaylistProvider() { 
    listenToDuration(); 
  } 

  void play() async { 
    final String path = _playlist[_currentSongIndex!].audioPath; 
    await _audioPlayer.stop(); 
    await _audioPlayer.play(AssetSource(path)); 
    _isPlaying = true; 
    notifyListeners(); 
  } 

  void pause() async { 
    await _audioPlayer.pause(); 
    _isPlaying = false; 
    notifyListeners(); 
  } 

  void resume() async { 
    await _audioPlayer.resume(); 
    _isPlaying = true; 
    notifyListeners(); 
  } 

  void pauseOrResume() async { 
    if (_isPlaying) { 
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
    if (_currentSongIndex == _playlist.length - 1) { 
      currentSongIndex = 0; 
    } else { 
      currentSongIndex = _currentSongIndex! + 1; 
    } 
    play(); 
  } 

  void playPreviousSong() async { 
    if (_currentDuration.inSeconds < 3) { 
      seek(Duration.zero); 
    } else { 
      if (_currentSongIndex! > 0) { 
        currentSongIndex = _currentSongIndex! - 1; 
      } else { 
        currentSongIndex = _playlist.length - 1; 
      } 
      play(); 
    } 
  } 

  void listenToDuration() { 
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
} 
