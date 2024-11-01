import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImageUrlModifier,
        SessionProvider,
        SocialwallModel,
        SocialwallService;

enum SocialwallMainApi { localIomadSocialwallGetcomment }

class SocialwallProvider extends ChangeNotifier {
  final SocialwallService socialwallService;
  String? _userPic;

  SocialwallProvider(this.socialwallService);

  String? getUserPictureUrl() {
    return _userPic;
  }

  List<SocialwallModel> socialwallPosts = [];
  List<SocialwallModel> getLikeComments = [];

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchPostData({
    SocialwallMainApi api = SocialwallMainApi.localIomadSocialwallGetcomment,
    String? postId,
    bool forceFetch = false,
    List<Map<String, String>>? data,
  }) async {
    if (!_isDataLoaded || forceFetch) {
      _isDataLoaded = false;
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case SocialwallMainApi.localIomadSocialwallGetcomment:
            parameters = {
              'postid': postId!,
            };
            break;
        }

        final fetchedData = await socialwallService.fetchPosts(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        switch (api) {
          default:
            getLikeComments = fetchedData;
            break;
        }
      } catch (error) {
        // print('Error fetching quiz data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }

  String _getWSFunction(SocialwallMainApi api) {
    switch (api) {
      case SocialwallMainApi.localIomadSocialwallGetcomment:
        return 'local_iomad_socialwall_getcomment';
    }
  }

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
