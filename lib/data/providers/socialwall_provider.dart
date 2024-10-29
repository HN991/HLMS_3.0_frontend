import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImageUrlModifier,
        SessionProvider,
        SocialwallModel,
        SocialwallService;

class SocialwallProvider extends ChangeNotifier {
  final SocialwallService socialwallService;
  String? _userPic;

  SocialwallProvider(this.socialwallService);

  String? getUserPictureUrl() {
    return _userPic;
  }

  List<SocialwallModel> socialwallPosts = [];

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<dynamic> fetchGetStreamData({bool forceFetch = false}) async {
    if (!_isDataLoaded || forceFetch) {
      _isDataLoaded = false;
      try {
        final token = await SessionProvider.getToken();
        final userPic = await SessionProvider.getUserPictureUrl();

        const userNode = '13';
        const getStreamToken =
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiMTMifQ.C8QuY4A1SM75dPvkw4SWbvfsXf6MV3yNnzXxfCbLV2U';

        _userPic = AppImageUrlModifier.modifyUrl(userPic!, token);

        socialwallPosts =
            await socialwallService.fetchGetStream(getStreamToken, userNode);
      } catch (error) {
        // print('Error fetching getstream data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }
}
