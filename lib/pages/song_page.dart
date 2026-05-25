// lib/pages/song_page.dart
import 'package:flutter/material.dart'; 
import 'package:flutter_audio_player_24_25/components/neu_box.dart'; 
import 'package:flutter_audio_player_24_25/models/playlist_provider.dart'; 
import 'package:provider/provider.dart'; 

class SongPage extends StatelessWidget { 
  const SongPage({super.key}); 

  String formatTime(Duration duration) { 
    String twoDigitSeconds = duration.inSeconds.remainder(60).toString().padLeft(2, "0"); 
    String formattedTime = "${duration.inMinutes}:$twoDigitSeconds"; 
    return formattedTime; 
  } 

  @override 
  Widget build(BuildContext context) { 
    return Consumer<PlaylistProvider>( 
      builder: (context, value, child) { 
        final playlist = value.playlist; 
        final currentSong = playlist[value.currentSongIndex ?? 0]; 
        
        double maxDuration = value.totalDuration.inSeconds.toDouble();
        double currentPosition = value.currentDuration.inSeconds.toDouble();
        if (maxDuration <= 0) {
          maxDuration = 1.0;
        }
        if (currentPosition > maxDuration) {
          currentPosition = maxDuration;
        }
        if (currentPosition < 0) {
          currentPosition = 0;
        }

        return Scaffold( 
          backgroundColor: Theme.of(context).colorScheme.surface, 
          body: SafeArea( 
            child: Padding( 
              padding: const EdgeInsets.only(left: 25, right: 25, bottom: 25), 
              child: Column( 
                mainAxisAlignment: MainAxisAlignment.center, 
                children: [ 
                  Row( 
                    mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                    children: [ 
                      IconButton( 
                        onPressed: () => Navigator.pop(context), 
                        icon: const Icon(Icons.arrow_back), 
                      ), 
                      const Text("P L A Y L I S T"), 
                      IconButton( 
                        onPressed: () {}, 
                        icon: const Icon(Icons.menu), 
                      ), 
                    ], 
                  ), 
                  const SizedBox(height: 25), 
                  
                  NeuBox( 
                    child: Column(
                      children: [ 
                        ClipRRect( 
                          borderRadius: BorderRadius.circular(8), 
                          child: Image.asset(
                            currentSong.albumArtImagePath,
                            fit: BoxFit.cover,
                          ), 
                        ), 
                        Padding( 
                          padding: const EdgeInsets.all(15.0), 
                          child: Row( 
                            mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                            children: [ 
                              Expanded(
                                child: Column( 
                                  crossAxisAlignment: CrossAxisAlignment.start, 
                                  children: [ 
                                    Text( 
                                      currentSong.songName, 
                                      style: const TextStyle( 
                                        fontWeight: FontWeight.bold, 
                                        fontSize: 20, 
                                      ), 
                                      overflow: TextOverflow.ellipsis,
                                    ), 
                                    Text(
                                      currentSong.artistName,
                                      overflow: TextOverflow.ellipsis,
                                    ), 
                                  ], 
                                ),
                              ), 
                              const Icon( 
                                Icons.favorite, 
                                color: Colors.red, 
                              ) 
                            ], 
                          ), 
                        ), 
                      ],
                    ), 
                  ), 
                  const SizedBox(height: 25), 
                  
                  Column( 
                    children: [ 
                      Padding( 
                        padding: const EdgeInsets.symmetric(horizontal: 25.0), 
                        child: Row( 
                          mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                          children: [ 
                            Text(formatTime(value.currentDuration)), 
                            const Icon(Icons.shuffle), 
                            const Icon(Icons.repeat), 
                            Text(formatTime(value.totalDuration)), 
                          ], 
                        ), 
                      ), 
                      
                      SliderTheme( 
                        data: SliderTheme.of(context).copyWith( 
                          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0), 
                        ), 
                        child: Slider( 
                          min: 0, 
                          max: maxDuration, 
                          value: currentPosition, 
                          activeColor: Colors.green, 
                          onChanged: (valor) { 
                          }, 
                          onChangeEnd: (valor) { 
                            value.seek(Duration(seconds: valor.toInt())); 
                          }, 
                        ), 
                      ), 
                    ], 
                  ), 
                  const SizedBox(height: 10), 
                  
                  Row( 
                    children: [ 
                      Expanded( 
                        child: GestureDetector( 
                          onTap: value.playPreviousSong, 
                          child: const NeuBox( 
                            child: Icon(Icons.skip_previous), 
                          ), 
                        ), 
                      ), 
                      const SizedBox(width: 20), 
                      
                      Expanded( 
                        flex: 2, 
                        child: GestureDetector( 
                          onTap: value.pauseOrResume, 
                          child: NeuBox( 
                            child: Icon( 
                              value.isPlaying ? Icons.pause : Icons.play_arrow, 
                            ), 
                          ), 
                        ), 
                      ), 
                      const SizedBox(width: 20), 
                      
                      Expanded( 
                        child: GestureDetector( 
                          onTap: value.playNextSong, 
                          child: const NeuBox( 
                            child: Icon(Icons.skip_next), 
                          ), 
                        ), 
                      ), 
                    ], 
                  ), 
                ], 
              ), 
            ), 
          ), 
        ); 
      }, 
    ); 
  } 
}
