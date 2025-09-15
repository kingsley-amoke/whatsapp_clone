import 'package:flutter/material.dart';
import 'package:story_view/controller/story_controller.dart';
import 'package:story_view/widgets/story_view.dart';
import 'package:tut/models/status.dart';

class StatusViewer extends StatelessWidget {
  final List<Status> statuses;
  const StatusViewer({super.key, required this.statuses});

  @override
  Widget build(BuildContext context) {
    final storyController = StoryController();

    return Scaffold(
      body: StoryView(
        controller: storyController,
        storyItems: statuses.map((item) {
          switch (item.type) {
            case StatusType.video:
              return StoryItem.pageVideo(
                item.status,
                controller: storyController,
              );

            case StatusType.photo:
              return StoryItem.pageImage(
                url: item.status,
                controller: storyController,
              );

            case StatusType.text:
              return StoryItem.text(
                title: item.status,
                backgroundColor: Colors.teal,
              );
          }
        }).toList(),

        repeat: false,
        onComplete: () => Navigator.pop(context),
      ),
    );
  }
}
