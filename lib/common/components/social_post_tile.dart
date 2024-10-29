import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppString,
        AppText,
        Avatar,
        DefaultTextField,
        SocialLink,
        SocialVideo;

class SocialPostTile extends StatelessWidget {
  final String userFullName;
  final String postDate;
  final String? activityType;
  final String? activityLink;
  final String likeCount;
  final String commentCount;
  final String replyUserCount;
  final String userProfilePicURL;
  final String postCreatorProfilePicURL;
  final String postBody;
  final String? postBodyImage;
  final bool? isHome;

  const SocialPostTile({
    super.key,
    required this.postDate,
    required this.likeCount,
    required this.commentCount,
    required this.replyUserCount,
    required this.userProfilePicURL,
    required this.postBody,
    this.postBodyImage,
    this.activityType,
    this.activityLink,
    required this.userFullName,
    required this.postCreatorProfilePicURL,
    this.isHome = true,
  });

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.only(top: 13),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Avatar(
                    imgUrl: postCreatorProfilePicURL,
                    size: 41.07,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userFullName, style: AppText.title_18_7),
                      const SizedBox(height: 2),
                      Text(
                        postDate,
                        style: AppText.title_13_1.copyWith(
                          color: AppColors.linkWater,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                postBody,
                style: AppText.title_17_3,
              ),
            ),

            // Post types
            if (activityType == "link" && activityLink != 'null')
              SocialLink(activityLink: activityLink)
            else if (activityType == "youtube" && activityLink != 'null')
              SocialVideo(videoURL: activityLink!)
            else if (activityType == "attachment" && postBodyImage != null)
              Padding(
                padding: const EdgeInsets.only(top: 10.0, left: 8, right: 8.0),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.network(
                      postBodyImage!,
                      width: 320,
                      alignment: Alignment.topLeft,
                      fit: BoxFit.cover,
                    )),
              )
            else
              Container(), // for other types

            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Image.asset(
                            AppImages.likeInactive,
                            width: 23,
                            height: 23,
                          ),
                          color: AppColors.transparent,
                        ),
                        const SizedBox(width: 15),
                        IconButton(
                          onPressed: () {},
                          icon: Image.asset(
                            AppImages.message,
                            width: 23,
                            height: 23,
                          ),
                          color: AppColors.transparent,
                        ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Text(
                        '$likeCount ${AppString.likes}  . $commentCount ${AppString.comments}',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(width: 12.5),
                ...List.generate(
                  5,
                  (i) => Align(
                    widthFactor: 0.55,
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: isHome == true
                          ? AppColors.white
                          : AppColors.antiflashWhite,
                      child: const CircleAvatar(
                        radius: 12,
                        backgroundColor: AppColors.jaggedIce,
                        // backgroundImage: NetworkImage(AppImages.femaleUserFive),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 7),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                      '${AppString.you} ${AppString.and} $replyUserCount ${AppString.others}'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Avatar(
                    imgUrl: userProfilePicURL,
                    size: 50,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DefaultTextField(
                      fieldName: AppString.writeAComment,
                      textEditingController: textController,
                      padding: 0,
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    icon: Image.asset(
                      AppImages.share,
                      width: 40,
                      height: 40,
                    ),
                    color: AppColors.transparent,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                    onPressed: () {
                      // Handle the send action
                    },
                  ),
                ],
              ),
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
}
