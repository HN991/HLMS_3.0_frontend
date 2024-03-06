import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show VideoPlayerProvider, AppColors;

class VideoPlayer extends StatelessWidget {
  final String videoURL;
  const VideoPlayer({super.key, required this.videoURL});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangeNotifierProvider(
        create: (context) => VideoPlayerProvider(videoURL),
        child: Container(
          color: AppColors.black,
          // height: 150,
          width: double.infinity,
          child: Center(
            child: Chewie(
                controller: ChewieController(
              videoPlayerController:
                  VideoPlayerProvider(videoURL).videoController,
              aspectRatio: 16 / 9, // Adjust as needed
              autoPlay: false,
              looping: false,
            )),
          ),
        ),
      ),
    );
  }
}
