import 'package:flutter/material.dart';

import 'package:chewie/chewie.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, VideoPlayerController;

class ActivityVideo extends StatefulWidget {
  final String videoURL;
  final Function(double) videoProgress;

  const ActivityVideo(
      {super.key, required this.videoURL, required this.videoProgress});

  @override
  State<ActivityVideo> createState() => _ActivityVideoState();
}

class _ActivityVideoState extends State<ActivityVideo> {
  late final ChewieController controller;
  late final VideoPlayerController videoPlayerController;

  @override
  void initState() {
    super.initState();
    videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(widget.videoURL));
    controller = ChewieController(
      videoPlayerController: videoPlayerController,
      aspectRatio: 16 / 9,
      autoInitialize: true,
      autoPlay: false,
      looping: false,
      errorBuilder: (context, errorMessage) {
        return Center(
          child: Text(
            errorMessage,
            style: const TextStyle(color: AppColors.antiflashWhite),
          ),
        );
      },
    );

    // Track progress
    videoPlayerController.addListener(() {
      if (videoPlayerController.value.isPlaying) {
        Duration currentPosition = videoPlayerController.value.position;
        Duration totalDuration = videoPlayerController.value.duration;
        double progress = currentPosition.inSeconds / totalDuration.inSeconds;
        if (progress == 1) {
          widget.videoProgress(progress);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.black,
        ),
        width: double.infinity,
        child: Center(
          child: Chewie(controller: controller),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.videoPlayerController.dispose();
    controller.dispose();
    super.dispose();
  }
}
