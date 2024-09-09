import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:chewie/chewie.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText, VideoPlayerController;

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
  bool isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(widget.videoURL));

    videoPlayerController.initialize().then((_) {
      if (mounted) {
        setState(() {
          isVideoInitialized = true;
        });
      }
    });

    controller = ChewieController(
      videoPlayerController: videoPlayerController,
      aspectRatio: 16 / 9,
      autoInitialize: true,
      autoPlay: false,
      looping: false,
      errorBuilder: (context, errorMessage) {
        return const Center(
          child: Text(
            AppString.pleaseTryAgainLater,
            style: TextStyle(color: AppColors.antiflashWhite),
          ),
        );
      },
      allowFullScreen: true,
      fullScreenByDefault: false,
      deviceOrientationsOnEnterFullScreen: [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ],
      deviceOrientationsAfterFullScreen: [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ],
    );

    // Track progress
    videoPlayerController.addListener(() {
      if (mounted && videoPlayerController.value.isPlaying) {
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
          borderRadius: AppResponsive.isDesktop(context)
              ? BorderRadius.circular(10)
              : BorderRadius.circular(0),
          color: AppColors.black,
        ),
        width: double.infinity,
        child: Center(
          child: isVideoInitialized
              ? Chewie(controller: controller)
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    Text(
                      AppString.loading,
                      style: AppText.title_12_3
                          .copyWith(color: AppColors.antiflashWhite),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    videoPlayerController.dispose();
    controller.dispose();
    super.dispose();
  }
}
