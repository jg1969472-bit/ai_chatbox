
import "package:ai_chatbox/features/show%20paper/controllers/sort_map.dart";
import "package:ai_chatbox/features/show%20paper/screens/paper_screen.dart";
import "package:flutter/material.dart";
import "package:provider/provider.dart";

class SetList extends StatelessWidget {
  const SetList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SortMap>();
    final mainMap = provider.mainMap;

    if (mainMap == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (mainMap.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("No papers found")),
      );
    }

    final List<dynamic> setlist =
        mainMap["upboard"]["class10"]["english"]["2025"] as List<dynamic>;

    if (setlist.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("No papers found")),
      );
    }

    

    return Scaffold(
      body: ListView.builder(
        itemCount: setlist.length,
        itemBuilder: (context, index) {
          final String setJsonPath =  mainMap["upboard"]["class10"]["english"]["2025"][index]["folder_path"];
          
          return Center(child: GestureDetector(
            onTap:() {Navigator.push(context, MaterialPageRoute(builder: (_) => PaperScreen(setJsonPath: setJsonPath, setId :setlist[index][ "set_code"] as String)));},
            child: Text(setlist[index][ "set_code"] as String)));
        },
      ),
    );
  }
}
