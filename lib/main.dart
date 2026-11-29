import 'package:ai_chatbox/core/api_key.dart';
import 'package:ai_chatbox/features/home/controller/contoller.dart';
import 'package:ai_chatbox/features/show%20paper/controllers/showpapers.dart';
import 'package:ai_chatbox/features/show%20paper/controllers/sort_map.dart';

import 'package:ai_chatbox/features/show%20paper/screens/setlist.dart';
import 'package:ai_chatbox/utilise/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Secrets.load();
  await Hive.initFlutter();
  await Hive.openBox("manifest_box");
  await Hive.openLazyBox("set_sdata");
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AiChatBox()),
        ChangeNotifierProvider(create: (_) => SortMap()),
        ChangeNotifierProvider(create: (_) => Showpapers()),
      ],
      child: const MyApp(),
    ),
  );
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
      home: const SetList(),
    );
  }
}
