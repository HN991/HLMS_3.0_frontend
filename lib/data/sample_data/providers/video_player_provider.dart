import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show VideoPlayerController;

class VideoPlayerProvider extends ChangeNotifier {
  late VideoPlayerController _videoPlayerController;

  VideoPlayerProvider(String videoURL) {
    _videoPlayerController = VideoPlayerController.asset(videoURL)
      ..initialize().then((_) {
        _videoPlayerController.setLooping(true);
        notifyListeners();
      });
  }

  VideoPlayerController get videoController => _videoPlayerController;

  @override
  void dispose() {
    _videoPlayerController.dispose();
    super.dispose();
  }
}
