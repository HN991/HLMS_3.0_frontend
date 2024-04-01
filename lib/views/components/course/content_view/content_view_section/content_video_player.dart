import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, VideoPlayerProvider;

class ContentVideoPlayer extends StatelessWidget {
  final String videoURL;
  const ContentVideoPlayer({super.key, required this.videoURL});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangeNotifierProvider(
        create: (context) => VideoPlayerProvider(videoURL),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppColors.black,
          ),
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
