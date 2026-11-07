import 'package:ai_chatbox/features/home/controller/contoller.dart';
import 'package:ai_chatbox/features/home/models/model.dart';
import 'package:ai_chatbox/utilise/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController usercontroller = TextEditingController();

  @override
  void dispose() {
    usercontroller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final chatboxProvider = context.watch<AiChatBox>();
    final TextTheme stextTheme = Theme.of(context).textTheme;
    final List<ChatMessageBox> messages = chatboxProvider.messages;
    

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(MAppSizes.sm),
          child: Column(
            children: [
              Text("ChatBox", style: stextTheme.headlineLarge),

              Expanded(
                child: ListView.builder(
                  itemCount: messages.length,
                  reverse: true,
                  itemBuilder: (context, index) {
                   
                    return Text(messages[index].text );
                  },
                ),
              ),
               TextField(
                        controller: usercontroller,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              final String userMessage = usercontroller.text;
                              chatboxProvider.ask(userMessage);
                              usercontroller.clear();
                            },
                            icon: Icon(Icons.add),
                          ),
                        ),
                      ),
              
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
