import 'package:ai_chatbox/utilise/constants/sizes.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme stextTheme = Theme.of(context).textTheme;
    
   return Scaffold(
    body: SafeArea(child: Padding(
      padding: const EdgeInsets.all(MAppSizes.sm),
      child: Column(
        children: [ Text("ChatBox",style: stextTheme.headlineLarge,)
      
      
        ],
      ),
    ))
   );
  }
}