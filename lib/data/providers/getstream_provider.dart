import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppImageUrlModifier, GetstreamModel, GetstreamService, SessionProvider;

class GetstreamProvider extends ChangeNotifier {
  final GetstreamService getstreamService;
  String? _userPic;

  GetstreamProvider(this.getstreamService);

  String? getUserPictureUrl() {
    return _userPic;
  }

  List<GetstreamModel> socialwallPosts = [];

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<dynamic> fetchGetStreamData({bool forceFetch = false}) async {
    if (!_isDataLoaded || forceFetch) {
      _isDataLoaded = false;
      try {
        final token = await SessionProvider.getToken();
        final userPic = await SessionProvider.getUserPictureUrl();
        // final userNode = await SessionProvider.getDepartmentId();
        // final getStreamToken = await SessionProvider.getGetStreamToken();

        const userNode = '13';
        const getStreamToken =
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiMTMifQ.C8QuY4A1SM75dPvkw4SWbvfsXf6MV3yNnzXxfCbLV2U';

        _userPic = AppImageUrlModifier.modifyUrl(userPic!, token);

        socialwallPosts =
            await getstreamService.fetchGetStream(getStreamToken, userNode);
      } catch (error) {
        // print('Error fetching getstream data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }
}
