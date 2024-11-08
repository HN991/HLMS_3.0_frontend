import 'package:flutter/material.dart';

import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive;

class SocialVideo extends StatefulWidget {
  final String videoURL;
  const SocialVideo({super.key, required this.videoURL});

  @override
  State<SocialVideo> createState() => _SocialVideoState();
}

class _SocialVideoState extends State<SocialVideo> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();

    final videoId = YoutubePlayerController.convertUrlToId(widget.videoURL);

    _controller = YoutubePlayerController.fromVideoId(
      videoId: videoId ?? '',
      autoPlay: false,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 8, right: 8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.white,
        ),
        height: 250,
        width: AppResponsive.isMobile(context)
            ? MediaQuery.of(context).size.width * 0.9
            : 480,
        child: YoutubePlayer(
          controller: _controller,
          aspectRatio: 16 / 9,
          backgroundColor: AppColors.white,
        ),
      ),
    );
  }
}
