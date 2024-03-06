import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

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
