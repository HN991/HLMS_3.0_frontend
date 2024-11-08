import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show SessionProvider, SocialwallModel, SocialwallService;

enum SocialwallApi {
  localIomadSocialwallGetcomment,
  localIomadSocialwallProfileImage,
  localIomadSocialwallImage,
  localIomadSocialwallLike,
  localIomadSocialwallUnlike,
  localIomadSocialwallDeleteComment
}

class SocialwallProvider extends ChangeNotifier {
  final SocialwallService socialwallService;
  String? _token;
  String? _userId;

  SocialwallProvider(this.socialwallService);

  String? getToken() {
    return _token;
  }

  String? getUserId() {
    return _userId;
  }

  final Map<String, List<SocialwallModel>> _imageCache =
      {}; //  // Maps to store cached images
  final Map<String, List<SocialwallModel>> _postImageCache =
      {}; //  // Maps to store cached post images
  final Map<String, List<SocialwallModel>> _likeCommentCache =
      {}; //  // Maps to store cached like comments

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  List<SocialwallModel> addLike = [];
  List<SocialwallModel> unlike = [];
  List<SocialwallModel> saveComment = [];
  List<SocialwallModel> deleteComment = [];
  List<SocialwallModel> getLikeCommentData({required String postId}) {
    return _likeCommentCache[postId] ?? [];
  }

  List<SocialwallModel> getImages({required String actorId}) {
    return _imageCache[actorId] ?? [];
  }

  List<SocialwallModel> getPostImages({required String postId}) {
    return _postImageCache[postId] ?? [];
  }

  Future<void> fetchPostData({
    SocialwallApi api = SocialwallApi.localIomadSocialwallGetcomment,
    String? postId,
    String? commentId,
    String? actorId,
    bool forceFetch = false,
    bool refresh = false,
    List<Map<String, String>>? data,
  }) async {
    if (!_isDataLoaded || forceFetch || refresh) {
      if (refresh) {
        if (api == SocialwallApi.localIomadSocialwallGetcomment &&
            postId != null) {
          _likeCommentCache.remove(postId);
        }
      }

      if (api == SocialwallApi.localIomadSocialwallProfileImage &&
          actorId != null &&
          _imageCache.containsKey(actorId)) {
        // Image data is already cached for this actorId
        return;
      }
      if (api == SocialwallApi.localIomadSocialwallImage &&
          postId != null &&
          _postImageCache.containsKey(postId)) {
        return;
      }
      if (api == SocialwallApi.localIomadSocialwallGetcomment &&
          postId != null &&
          _likeCommentCache.containsKey(postId) &&
          !refresh) {
        return;
      }

      _isDataLoaded = false;
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();
        final companyId = await SessionProvider.getCompanyId();

        _token = token;
        _userId = userId;

        late Map<String, String> parameters;

        switch (api) {
          case SocialwallApi.localIomadSocialwallGetcomment:
            parameters = {
              'postid': postId!,
            };
            break;
          case SocialwallApi.localIomadSocialwallProfileImage:
            parameters = {
              'userid': actorId!,
            };
            break;
          case SocialwallApi.localIomadSocialwallImage:
            parameters = {
              'postid': postId!,
            };
            break;
          case SocialwallApi.localIomadSocialwallLike:
            parameters = {
              'userid': userId,
              'postid': postId!,
              'companyid': companyId.toString(),
            };
            break;
          case SocialwallApi.localIomadSocialwallUnlike:
            parameters = {
              'userid': userId,
              'postid': postId!,
            };
            break;
          case SocialwallApi.localIomadSocialwallDeleteComment:
            parameters = {
              'userid': userId,
              'commentid': commentId!,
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
          case SocialwallApi.localIomadSocialwallProfileImage:
            _imageCache[actorId!] = fetchedData;
            break;
          case SocialwallApi.localIomadSocialwallImage:
            _postImageCache[postId!] = fetchedData;
            break;
          case SocialwallApi.localIomadSocialwallLike:
            addLike = fetchedData;
            break;
          case SocialwallApi.localIomadSocialwallUnlike:
            unlike = fetchedData;
            break;
          case SocialwallApi.localIomadSocialwallDeleteComment:
            deleteComment = fetchedData;
            break;
          default:
            _likeCommentCache[postId!] = fetchedData;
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

  String _getWSFunction(SocialwallApi api) {
    switch (api) {
      case SocialwallApi.localIomadSocialwallGetcomment:
        return 'local_iomad_socialwall_getcomment';
      case SocialwallApi.localIomadSocialwallProfileImage:
        return 'local_iomad_socialwall_profileimage';
      case SocialwallApi.localIomadSocialwallImage:
        return 'local_iomad_socialwall_image';
      case SocialwallApi.localIomadSocialwallLike:
        return 'local_iomad_socialwall_like';
      case SocialwallApi.localIomadSocialwallUnlike:
        return 'local_iomad_socialwall_unlike';
      case SocialwallApi.localIomadSocialwallDeleteComment:
        return 'local_iomad_socialwall_deletecomment';
    }
  }

  Future<dynamic> saveCommentData(String? postId, String data,
      {bool forceFetch = false}) async {
    if (!_isDataLoaded || forceFetch) {
      _isDataLoaded = false;
      try {
        final token = await SessionProvider.getToken();
        final userId = await SessionProvider.getuserId();

        final params = <String, dynamic>{};
        params['wstoken'] = token;
        params['moodlewsrestformat'] = 'json';
        params['wsfunction'] = 'local_iomad_socialwall_createcomment';
        params['userid'] = userId;
        params['postid'] = postId;
        params['comment'] = data;

        saveComment = await socialwallService.createComment(params);
      } catch (error) {
        // print('Error fetching save comment data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }
}
