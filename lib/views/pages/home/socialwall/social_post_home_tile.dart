import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppImageUrlModifier,
        AppImages,
        CommentList,
        LikeCommentHomePage,
        SocialPostBody,
        SocialwallApi,
        SocialwallModel,
        SocialwallProvider;

class SocialPostHomeTile extends StatefulWidget {
  final String userFullName;
  final String postDate;
  final String? activityType;
  final String? activityLink;
  final String userProfilePicURL;
  final String postBody;
  final String postId;
  final String actorId;

  const SocialPostHomeTile({
    super.key,
    required this.postDate,
    required this.userProfilePicURL,
    required this.postBody,
    this.activityType,
    this.activityLink,
    required this.userFullName,
    required this.postId,
    required this.actorId,
  });

  @override
  State<SocialPostHomeTile> createState() => _SocialPostHomeTileState();
}

class _SocialPostHomeTileState extends State<SocialPostHomeTile> {
  final ValueNotifier<String> likeCount = ValueNotifier('0');
  final ValueNotifier<String> replyUserCount = ValueNotifier('0');
  final ValueNotifier<bool> userLiked = ValueNotifier(false);
  final ValueNotifier<String> commentCount = ValueNotifier('0');
  final ValueNotifier<List<CommentList>> commentListNotifier =
      ValueNotifier([]);
  late Future<dynamic> _fetchHomeLikeCommentData;
  late Future<dynamic> _fetchHomeImgData;

  @override
  void initState() {
    super.initState();
    _fetchHomeLikeCommentData = _futureData();
    _fetchHomeImgData = _futureDataImg();
  }

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    String actorImage = '';
    String postImage = '';

    return Padding(
      padding: const EdgeInsets.only(top: 13),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Builder(builder: (context) {
              return AppFutureBuilder(
                fetchData: () => _fetchHomeImgData,
                successBuilder: () {
                  final profileImageProvider =
                      Provider.of<SocialwallProvider>(context, listen: false);

                  final postImageProvider =
                      Provider.of<SocialwallProvider>(context, listen: false);

                  List<SocialwallModel> actorImages =
                      profileImageProvider.getImages(actorId: widget.actorId);

                  final token = profileImageProvider.getToken();

                  actorImage = actorImages.isNotEmpty
                      ? AppImageUrlModifier.modifyUrl(
                          actorImages.first.userpic!, token!)
                      : AppImages.defaultAvatar;

                  List<SocialwallModel> postImages =
                      postImageProvider.getPostImages(postId: widget.postId);

                  postImage = postImages.isNotEmpty
                      ? AppImageUrlModifier.modifyUrl(
                          postImages.first.image!, token!)
                      : AppImages.certificate;

                  return SocialPostBody(
                    postCreatorProfilePicURL: actorImage,
                    userFullName: widget.userFullName,
                    postDate: widget.postDate,
                    postBody: widget.postBody,
                    activityLink: widget.activityLink,
                    activityType: widget.activityType,
                    postBodyImage: postImage,
                    postId: widget.postId,
                  );
                },
                errorBuilder: (error) => Text('Error: $error'),
                loadingIndicatorHeight: 100.0,
              );
            }),
            Builder(
              builder: (context) {
                final likeCommentProvider =
                    Provider.of<SocialwallProvider>(context, listen: false);

                return AppFutureBuilder(
                  key: ValueKey(_fetchHomeLikeCommentData),
                  fetchData: () => _fetchHomeLikeCommentData,
                  successBuilder: () {
                    List<SocialwallModel>? likeCommentData = likeCommentProvider
                        .getLikeCommentData(postId: widget.postId);

                    final loggedUserId = likeCommentProvider.getUserId();

                    if (likeCommentData.isNotEmpty) {
                      final likeInfoList = likeCommentData.first.likeInfo;
                      userLiked.value = likeInfoList?.any((like) =>
                              like.userId == loggedUserId.toString()) ??
                          false;
                    }

                    likeCount.value = likeCommentData.isNotEmpty
                        ? likeCommentData.first.likeCount!
                        : '0';

                    int likeCountInt = int.tryParse(likeCount.value) ?? 0;

                    replyUserCount.value = userLiked.value
                        ? (likeCountInt - 1).toString()
                        : likeCount.value;

                    commentCount.value = likeCommentData.isNotEmpty
                        ? likeCommentData.first.commentList!.length.toString()
                        : '0';

                    commentListNotifier.value = likeCommentData.isNotEmpty
                        ? likeCommentData.first.commentList!
                        : [];

                    return ValueListenableBuilder(
                      valueListenable: likeCount,
                      builder: (context, likeValue, _) {
                        return ValueListenableBuilder(
                          valueListenable: commentCount,
                          builder: (context, commentValue, _) {
                            return LikeCommentHomePage(
                              textController: textController,
                              userProfilePicURL: widget.userProfilePicURL,
                              likeCount: likeValue,
                              commentCount: commentValue,
                              userLiked: userLiked.value,
                              replyUserCount: replyUserCount.value,
                              postId: widget.postId,
                              updateLikeCallback: _updateHomeLike,
                              commentListNotifier: commentListNotifier,
                              updateCommentCallback: _updateHomeComment,
                              loggedUserId: loggedUserId.toString(),
                            );
                          },
                        );
                      },
                    );
                  },
                  errorBuilder: (error) => Text('Error: $error'),
                  loadingIndicatorHeight: 180,
                );
              },
            ),
            const SizedBox(height: 23),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Divider(color: AppColors.lightGrey),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _futureData(
      {bool refresh = false, bool forceFetch = false}) async {
    final likeCommentProvider =
        Provider.of<SocialwallProvider>(context, listen: false);

    await likeCommentProvider.fetchPostData(
      postId: widget.postId,
      forceFetch: true,
      refresh: refresh,
    );
  }

  Future<void> _futureDataImg(
      {bool refresh = false, bool forceFetch = false}) async {
    final profileImageProvider =
        Provider.of<SocialwallProvider>(context, listen: false);
    final postImageProvider =
        Provider.of<SocialwallProvider>(context, listen: false);

    await Future.wait([
      _fetchFirstAPI(profileImageProvider, widget.actorId,
          forceFetch: forceFetch, refresh: refresh),
      _fetchSecondAPI(postImageProvider, widget.postId,
          forceFetch: forceFetch, refresh: refresh),
    ]);
  }

  Future<void> _fetchFirstAPI(SocialwallProvider provider, String actorId,
      {bool refresh = false, bool forceFetch = false}) async {
    await provider.fetchPostData(
      api: SocialwallApi.localIomadSocialwallProfileImage,
      actorId: widget.actorId,
    );
  }

  Future<void> _fetchSecondAPI(SocialwallProvider provider, String postId,
      {bool refresh = false, bool forceFetch = false}) async {
    await provider.fetchPostData(
      api: SocialwallApi.localIomadSocialwallImage,
      postId: widget.postId,
    );
  }

  void _updateHomeLike(
      String newLikeCount, bool likedStatus, String newReplyUserCount) {
    likeCount.value = newLikeCount;
    userLiked.value = likedStatus;
    replyUserCount.value = newReplyUserCount;

    _fetchHomeLikeCommentData = _futureData(refresh: true);
  }

  void _updateHomeComment(String newCommentCount) async {
    commentCount.value = newCommentCount;

    if (int.parse(newCommentCount) > commentListNotifier.value.length ||
        int.parse(newCommentCount) < commentListNotifier.value.length) {
      await _futureData(refresh: true, forceFetch: true);

      if (mounted) {
        final likeCommentProvider =
            Provider.of<SocialwallProvider>(context, listen: false);
        final likeCommentData =
            likeCommentProvider.getLikeCommentData(postId: widget.postId);

        commentListNotifier.value = likeCommentData.isNotEmpty
            ? likeCommentData.first.commentList!
            : [];
      }
    }
  }
}
