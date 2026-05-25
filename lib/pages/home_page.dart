// lib/pages/home_page.dart
import 'package:flutter/material.dart'; 
import 'package:flutter_audio_player_24_25/models/song.dart'; 
import 'package:flutter_audio_player_24_25/pages/song_page.dart'; 
import 'package:provider/provider.dart'; 
import 'package:flutter_audio_player_24_25/models/playlist_provider.dart'; 
import 'package:flutter_audio_player_24_25/components/my_drawer.dart';

class HomePage extends StatefulWidget { 
  const HomePage({super.key}); 

  @override 
  State<HomePage> createState() => _HomePageState(); 
} 

class _HomePageState extends State<HomePage> { 
  late final PlaylistProvider playlistProvider; 

  @override 
  void initState() { 
    super.initState(); 
    playlistProvider = Provider.of<PlaylistProvider>(context, listen: false); 
  } 

  void goToSong(int songIndex) { 
    playlistProvider.currentSongIndex = songIndex; 
    Navigator.push( 
      context, 
      MaterialPageRoute( 
        builder: (context) => const SongPage(), 
      ), 
    ); 
  } 

  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      backgroundColor: Theme.of(context).colorScheme.surface, 
      appBar: AppBar( 
        title: const Text("P L A Y L I S T"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ), 
      drawer: const MyDrawer(),
      body: Consumer<PlaylistProvider>( 
        builder: (context, value, child) { 
          final List<Song> playlist = value.playlist; 
          return ListView.builder( 
            itemCount: playlist.length, 
            itemBuilder: (context, index) { 
              final Song song = playlist[index]; 
              return ListTile( 
                title: Text(song.songName), 
                subtitle: Text(song.artistName), 
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset(
                    song.albumArtImagePath,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ), 
                onTap: () => goToSong(index), 
              ); 
            }, 
          ); 
        }, 
      ), 
    ); 
  } 
} 
