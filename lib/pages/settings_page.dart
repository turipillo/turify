// lib/pages/settings_page.dart
import 'package:flutter/cupertino.dart'; 
import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart'; 
import '../themes/theme_provider.dart'; 

class SettingsPage extends StatelessWidget { 
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      backgroundColor: Theme.of(context).colorScheme.secondary, 
      appBar: AppBar( 
        title: const Text("S E T T I N G S"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container( 
        decoration: BoxDecoration( 
          color: Theme.of(context).colorScheme.surface, 
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.all(25),
        child: Row( 
          mainAxisAlignment: MainAxisAlignment.spaceBetween, 
          children: [
            const Text( 
              "Dark Mode", 
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            CupertinoSwitch( 
              value: Provider.of<ThemeProvider>(context, listen: true).isDarkMode, 
              onChanged: (value) => Provider.of<ThemeProvider>(context, listen: false).toggleTheme(),
            ),
          ],
        ),
      ),
    );
  } 
} 
