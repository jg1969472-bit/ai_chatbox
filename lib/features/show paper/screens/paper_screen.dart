import 'package:ai_chatbox/features/show%20paper/controllers/showpapers.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ai_chatbox/core/services/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PaperScreen extends StatefulWidget {
  const PaperScreen({
    super.key,
    required this.setJsonPath,
    required this.setId,
  });
  final String setJsonPath;
  final String setId;

  @override
  State<PaperScreen> createState() => _PaperScreenState();
}

class _PaperScreenState extends State<PaperScreen> {
  late Future<List<dynamic>> _paperListFuture;
  final Set<int> _visibleAnswers = {};

  @override
  void initState() {
    super.initState();
    _loadPapers();
  }

  void _loadPapers() {
    _paperListFuture = context.read<Showpapers>().downloadSetJson(
      widget.setJsonPath,
      widget.setId,
    );
  }

  @override
  void didUpdateWidget(covariant PaperScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.setJsonPath != widget.setJsonPath ||
        oldWidget.setId != widget.setId) {
      _visibleAnswers.clear();
      _loadPapers();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool islight = (Theme.of(context).brightness == Brightness.light)
        ? true
        : false;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: FutureBuilder<List<dynamic>>(
            future: _paperListFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Text('Error loading papers: ${snapshot.error}'),
                );
              }

              final paperList = snapshot.data ?? [];
              if (paperList.isEmpty) {
                print(paperList);
                return const Center(child: Text('No papers found'));
              }

              return ListView.builder(
                itemCount: paperList.length,
                itemBuilder: (context, index) {
                  final paper = paperList[index];
                  final imageFile = paper is Map ? paper["image_file"] : null;
                  final imageUrl =
                      "${Url.baseUrl}/${widget.setJsonPath}/$imageFile";

                  return Column(
                    children: [
                      CachedNetworkImage(
                        imageUrl: imageUrl,
                        imageBuilder: (context, imageProvider) => ColorFiltered(
                          colorFilter: islight
                              ? ColorFilter.mode(
                                  Color(0xFFF8F7F2),
                                  BlendMode.multiply,
                                )
                              : ColorFilter.matrix([
                                  -0.81,
                                  0,
                                  0,
                                  0,
                                  226,
                                  0,
                                  -0.80,
                                  0,
                                  0,
                                  232,
                                  0,
                                  0,
                                  -0.77,
                                  0,
                                  240,
                                  0,
                                  0,
                                  0,
                                  1,
                                  0,
                                ]),
                          child: Image(image: imageProvider),
                        ),

                        fit: BoxFit.contain,
                        placeholder: (context, url) => const SizedBox(
                          height: 200,
                          child: Center(child: CircularProgressIndicator()),
                        ),
                        errorWidget: (context, url, error) => const SizedBox(
                          height: 200,
                          child: Center(
                            child: Icon(Icons.broken_image_outlined),
                          ),
                        ),
                      ),
                      GestureDetector(
                        child: const Text("Ans"),
                        onTap: () {
                          setState(() {
                            if (!_visibleAnswers.add(index)) {
                              _visibleAnswers.remove(index);
                            }
                          });
                        },
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        child: _visibleAnswers.contains(index)
                            ? Text("${paper["answer_text"]}")
                            : const SizedBox.shrink(),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
