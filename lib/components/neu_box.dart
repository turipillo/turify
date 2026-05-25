// lib/components/neu_box.dart
import 'package:flutter/material.dart'; 

class NeuBox extends StatelessWidget { 
  final Widget? child; 

  const NeuBox({ 
    super.key, 
    required this.child, 
  }); 

  @override 
  Widget build(BuildContext context) { 
    return Container( 
      decoration: BoxDecoration( 
        color: Theme.of(context).colorScheme.secondary, 
        borderRadius: BorderRadius.circular(8), 
        border: Border.all(
          color: Theme.of(context).colorScheme.primary,
        ),
      ), 
      padding: const EdgeInsets.all(12), 
      child: child, 
    ); 
  } 
} 
