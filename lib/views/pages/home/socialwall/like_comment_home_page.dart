import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppDateTimeFormats,
        AppImageUrlModifier,
        AppImages,
        CommentList,
        SocialPostAddComment,
        SocialPostLike,
        SocialPostNoComment,
        SocialPostUserComments,
        SocialwallApi,
        SocialwallModel,
        SocialwallProvider;

class LikeCommentHomePage extends StatefulWidget {
  final String postId;
  final String userProfilePicURL;
  final String likeCount;
  final String commentCount;
  final bool userLiked;
  final String replyUserCount;
  final String loggedUserId;
  final Function(String, bool, String) updateLikeCallback;
  final Function(String) updateCommentCallback;
  final ValueNotifier<List<CommentList>> commentListNotifier;

  const LikeCommentHomePage({
    super.key,
    required this.textController,
    required this.userProfilePicURL,
    required this.likeCount,
    required this.commentCount,
    required this.userLiked,
    required this.replyUserCount,
    required this.postId,
    required this.updateLikeCallback,
    required this.updateCommentCallback,
    required this.commentListNotifier,
    required this.loggedUserId,
  });

  final TextEditingController textController;

  @override
  State<LikeCommentHomePage> createState() => _LikeCommentPageState();
}

class _LikeCommentPageState extends State<LikeCommentHomePage> {
  Map<String, String> userImages = {};
  bool showHomeComments = false;

  @override
  Widget build(BuildContext context) {
    String postedTime = '';

    return Column(
      children: [
        SocialPostLike(
          likeCount: widget.likeCount,
          commentCount: widget.commentCount,
          replyUserCount: widget.replyUserCount,
          userLiked: widget.userLiked,
          onPressedLike: () async {
            await _addHomeLike(context, widget.postId);
          },
          onPressedUnLike: () async {
            await _removeHomeLike(context, widget.postId);
          },
          onPressedComment: () async {
            setState(() {
              showHomeComments = !showHomeComments;
            });
            if (showHomeComments) {
              await _fetchUserImages();
            }
          },
        ),
        const SizedBox(height: 20),
        SocialPostAddComment(
          userProfilePicURL: widget.userProfilePicURL,
          textController: widget.textController,
          onPressedAddComment: () async {
            await _addHomeComment(context, widget.postId);
          },
        ),
        if (showHomeComments)
          ValueListenableBuilder<List<CommentList>>(
              valueListenable: widget.commentListNotifier,
              builder: (context, commentList, _) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: widget.commentListNotifier.value.isEmpty
                      ? const SocialPostNoComment()
                      : Container(
                          constraints: commentList.length <= 2
                              ? null
                              : const BoxConstraints(maxHeight: 200),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: commentList.length <= 2
                                ? const NeverScrollableScrollPhysics()
                                : const BouncingScrollPhysics(),
                            padding: const EdgeInsets.only(bottom: 5.0),
                            itemCount: commentList.length,
                            itemBuilder: (context, index) {
                              final comment = commentList[index];
                              postedTime =
                                  AppDateTimeFormats.formatToCustomPostTime(
                                      comment.time);

                              final userProfilePicURL =
                                  userImages[comment.userId.toString()] ??
                                      AppImages.defaultAvatar;

                              return SocialPostUserComments(
                                userProfilePicURL: userProfilePicURL,
                                userFullName: comment.name,
                                userComment: comment.comment,
                                postedTime: postedTime,
                                onTappedDeleteComment: () async {
                                  await _deleteHomeComment(
                                      context, comment.id.toString());
                                },
                                loggedUserId: widget.loggedUserId,
                                commenterId: comment.userId.toString(),
                              );
                            },
                          ),
                        ),
                );
              }),
      ],
    );
  }

  Future<void> _addHomeLike(BuildContext context, String postId) async {
    final addLikeProvider =
        Provider.of<SocialwallProvider>(context, listen: false);

    await addLikeProvider.fetchPostData(
      api: SocialwallApi.localIomadSocialwallLike,
      postId: postId,
      forceFetch: true,
    );
    widget.updateLikeCallback((int.parse(widget.likeCount) + 1).toString(),
        true, widget.replyUserCount);
  }

  Future<void> _removeHomeLike(BuildContext context, String postId) async {
    final removeLikeProvider =
        Provider.of<SocialwallProvider>(context, listen: false);

    await removeLikeProvider.fetchPostData(
      api: SocialwallApi.localIomadSocialwallUnlike,
      postId: postId,
      forceFetch: true,
    );

    widget.updateLikeCallback((int.parse(widget.likeCount) - 1).toString(),
        false, widget.replyUserCount);
  }

  Future<void> _addHomeComment(BuildContext context, String postId) async {
    final addCommentProvider =
        Provider.of<SocialwallProvider>(context, listen: false);
    final commentText = widget.textController.text.trim();

    if (commentText.isNotEmpty) {
      final data = commentText;
      await addCommentProvider.saveCommentData(postId, data, forceFetch: true);

      widget.textController.clear();

      widget.updateCommentCallback(
        (int.parse(widget.commentCount) + 1).toString(),
      );
    }
  }

  Future<void> _deleteHomeComment(
      BuildContext context, String commentId) async {
    final deleteCommentProvider =
        Provider.of<SocialwallProvider>(context, listen: false);

    await deleteCommentProvider.fetchPostData(
      api: SocialwallApi.localIomadSocialwallDeleteComment,
      commentId: commentId,
      forceFetch: true,
    );

    widget.updateCommentCallback(
      (int.parse(widget.commentCount) - 1).toString(),
    );
  }

  Future<void> _fetchUserImages() async {
    final profilePicProvider =
        Provider.of<SocialwallProvider>(context, listen: false);
    for (var comment in widget.commentListNotifier.value) {
      final commenterId = comment.userId.toString();
      await profilePicProvider.fetchPostData(
          api: SocialwallApi.localIomadSocialwallProfileImage,
          actorId: commenterId,
          forceFetch: true);
      List<SocialwallModel> userImagesList =
          profilePicProvider.getImages(actorId: commenterId);

      if (userImagesList.isNotEmpty) {
        final token = profilePicProvider.getToken();
        userImages[commenterId] = AppImageUrlModifier.modifyUrl(
          userImagesList.first.userpic!,
          token!,
        );
      } else {
        userImages[commenterId] = AppImages.defaultAvatar;
      }
    }
    setState(() {});
  }
}
