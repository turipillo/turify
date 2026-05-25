// lib/main.dart
import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart'; 
import 'package:flutter_audio_player_24_25/themes/theme_provider.dart'; 
import 'package:flutter_audio_player_24_25/models/playlist_provider.dart'; 
import 'package:flutter_audio_player_24_25/pages/home_page.dart'; 

void main() { 
  runApp( 
    MultiProvider( 
      providers: [ 
        ChangeNotifierProvider(create: (context) => ThemeProvider()), 
        ChangeNotifierProvider(create: (context) => PlaylistProvider()), 
      ], 
      child: const MyApp(), 
    ), 
  ); 
} 

class MyApp extends StatelessWidget { 
  const MyApp({super.key}); 

  @override 
  Widget build(BuildContext context) { 
    return MaterialApp( 
      debugShowCheckedModeBanner: false, 
      home: const HomePage(), 
      theme: Provider.of<ThemeProvider>(context).themeData, 
    ); 
  } 
} 
