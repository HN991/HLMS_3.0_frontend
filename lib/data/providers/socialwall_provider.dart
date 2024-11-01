import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show SessionProvider, SocialwallModel, SocialwallService;

enum SocialwallMainApi {
  localIomadSocialwallGetcomment,
  localIomadSocialwallProfileImage
}

class SocialwallProvider extends ChangeNotifier {
  final SocialwallService socialwallService;
  String? _token;

  SocialwallProvider(this.socialwallService);

  String? getToken() {
    return _token;
  }

  final Map<String, List<SocialwallModel>> _imageCache =
      {}; //  // Maps to store cached images

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  List<SocialwallModel> getLikeComments = [];

  List<SocialwallModel> getImages({required String actorId}) {
    return _imageCache[actorId] ?? [];
  }

  Future<void> fetchPostData({
    SocialwallMainApi api = SocialwallMainApi.localIomadSocialwallGetcomment,
    String? postId,
    String? actorId,
    bool forceFetch = false,
    List<Map<String, String>>? data,
  }) async {
    if (!_isDataLoaded || forceFetch) {
      if (api == SocialwallMainApi.localIomadSocialwallProfileImage &&
          actorId != null &&
          _imageCache.containsKey(actorId)) {
        // Image data is already cached for this actorId
        return;
      }

      _isDataLoaded = false;
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        _token = token;

        late Map<String, String> parameters;

        switch (api) {
          case SocialwallMainApi.localIomadSocialwallGetcomment:
            parameters = {
              'postid': postId!,
            };
            break;
          case SocialwallMainApi.localIomadSocialwallProfileImage:
            parameters = {
              'userid': actorId!,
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
          case SocialwallMainApi.localIomadSocialwallProfileImage:
            _imageCache[actorId!] = fetchedData;
            break;
          default:
            getLikeComments = fetchedData;
            break;
        }
      } catch (error) {
        // print('Error fetching data in provider: $error');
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
      case SocialwallMainApi.localIomadSocialwallProfileImage:
        return 'local_iomad_socialwall_profileimage';
    }
  }
}
