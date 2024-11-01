import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, Avatar, SocialLink, SocialVideo;

class SocialPostBody extends StatelessWidget {
  final String postCreatorProfilePicURL;
  final String userFullName;
  final String postDate;
  final String postBody;
  final String? activityType;
  final String? activityLink;
  final String? postBodyImage;

  const SocialPostBody({
    super.key,
    required this.postCreatorProfilePicURL,
    required this.userFullName,
    required this.postDate,
    required this.postBody,
    this.activityType,
    this.activityLink,
    this.postBodyImage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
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
      ],
    );
  }
}
