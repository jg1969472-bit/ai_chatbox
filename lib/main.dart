import 'package:ai_chatbox/core/api_key.dart';
import 'package:ai_chatbox/features/home/controller/contoller.dart';
import 'package:ai_chatbox/features/home/screens/main_page.dart';
import 'package:ai_chatbox/utilise/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Secrets.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      theme: MAppTheme.lightTheme,
      darkTheme: MAppTheme.darkTheme,
      home: ChangeNotifierProvider(create: (_) => AiChatBox(),
      child: const HomePage(),) ,

    );
    
     
  }
}
