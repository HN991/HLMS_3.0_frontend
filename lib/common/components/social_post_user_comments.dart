import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText, Avatar;

class SocialPostUserComments extends StatelessWidget {
  final String userProfilePicURL;
  final String userFullName;
  final String userComment;
  final String postedTime;
  final String commenterId;
  final String loggedUserId;
  final VoidCallback onTappedDeleteComment;

  const SocialPostUserComments({
    super.key,
    required this.userProfilePicURL,
    required this.userFullName,
    required this.userComment,
    required this.postedTime,
    required this.onTappedDeleteComment,
    required this.loggedUserId,
    required this.commenterId,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5.0),
      child: Row(
        children: [
          Avatar(
            imgUrl: userProfilePicURL,
            size: 50,
          ),
          const SizedBox(width: 12.5),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15.0, 8.0, 15.0, 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(userFullName, style: AppText.title_13_7),
                  const SizedBox(height: 2),
                  Text(userComment, style: AppText.title_14_6),
                  const SizedBox(height: 5.0),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 15.0),
                        child: Text(postedTime,
                            style: AppText.title_12_7
                                .copyWith(color: AppColors.stormGrey)),
                      ),
                      // Padding(
                      //        padding: const EdgeInsets.only(right: 15.0),
                      //   child: Text('Edit',
                      //       style: AppText.title_12_7
                      //           .copyWith(color: AppColors.stormGrey)),
                      // ),
                      if (commenterId == loggedUserId)
                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: onTappedDeleteComment,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 5.0),
                              child: Text(
                                AppString.delete,
                                style: AppText.title_12_7
                                    .copyWith(color: AppColors.stormGrey),
                              ),
                            ),
                          ),
                        ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
