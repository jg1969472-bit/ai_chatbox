import 'dart:typed_data';

import 'package:ai_chatbox/features/home/controller/contoller.dart';
import 'package:ai_chatbox/features/home/controller/pick_image.dart';
import 'package:ai_chatbox/features/home/controller/scroll_to_bottom.dart';
import 'package:ai_chatbox/features/home/models/model.dart';
import 'package:ai_chatbox/features/home/screens/image_filter.dart';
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
  final FocusNode userFocus = FocusNode();
  final ScrollController aiScrollcontroller = ScrollController();

  @override
  void dispose() {
    usercontroller.dispose();
    userFocus.dispose();
    aiScrollcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatboxProvider = context.watch<AiChatBox>();
    final TextTheme stextTheme = Theme.of(context).textTheme;
    final List<ChatMessageBox> messages = chatboxProvider.messages;
    final bool isLoading = chatboxProvider.isLoading;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(MAppSizes.sm),
          child: Column(
            children: [
              Text("ChatBox", style: stextTheme.headlineLarge),
              ImageFilterPage(),
              Image.asset("assets/images/textimage.png",width : 200),

              Expanded(
                child: ListView.builder(
                  controller: aiScrollcontroller,
                  itemCount: messages.length,

                  itemBuilder: (context, index) {
                    final isUser = messages[index].isuser;
                    if (isUser) {
                      return Align(
                        alignment: AlignmentGeometry.centerRight,

                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * .8,
                          ),
                          child: Card(
                            margin: EdgeInsets.all(MAppSizes.sm),

                            child: Padding(
                              padding: const EdgeInsets.all(MAppSizes.sm),
                              child: Text(
                                messages[index].text,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          ),
                        ),
                      );
                    }

                    return Align(
                      alignment: AlignmentGeometry.centerLeft,

                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * .8,
                        ),
                        child: Card(
                          margin: EdgeInsets.all(MAppSizes.sm),
                          child: Padding(
                            padding: const EdgeInsets.all(MAppSizes.sm),
                            child: Text(messages[index].text),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              TextField(
                textInputAction: TextInputAction.send,
                focusNode: userFocus,
                onSubmitted: (value) {
                  if (value.trim().isEmpty || isLoading){
                    userFocus.requestFocus();
                    return;

                  } 
                  chatboxProvider.ask(value);
                  usercontroller.clear();
                  userFocus.requestFocus();
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    Listviewscroller.scrollToBottom(aiScrollcontroller);
                  });
                },

                controller: usercontroller,
                decoration: InputDecoration(
                  prefixIcon: IconButton(onPressed: () async {
                    final List<Uint8List> allphotos = await PickImages().pickImage();
                    chatboxProvider.askForSets(allphotos);
                    
                  }, icon: Icon(Icons.add)),
                  suffixIcon: IconButton(
                    onPressed: () {
                      final String userMessage = usercontroller.text;
                      if (userMessage.isEmpty || isLoading) return;
                      chatboxProvider.ask(userMessage);
                      usercontroller.clear();
                    },
                    icon: isLoading? Icon(Icons.square,size: MAppSizes.ism,): Icon(Icons.send),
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
