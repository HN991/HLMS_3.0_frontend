import 'package:flutter/material.dart';

import 'package:url_launcher/url_launcher.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppString, AppText, SocialImage;

class SocialLink extends StatefulWidget {
  final String? activityLink;
  final String postId;
  final String? postBodyImage;

  const SocialLink({
    super.key,
    required this.activityLink,
    required this.postId,
    this.postBodyImage,
  });

  @override
  State<SocialLink> createState() => _SocialLinkState();
}

class _SocialLinkState extends State<SocialLink> {
  @override
  Widget build(BuildContext context) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    return GestureDetector(
      onTap: () async {
        if (widget.activityLink != null && widget.activityLink!.isNotEmpty) {
          Uri uri = Uri.parse(widget.activityLink!);

          if (await canLaunchUrl(uri)) {
            await launchUrl(
              uri,
              mode: LaunchMode.externalApplication,
              webOnlyWindowName: '_blank',
            );
          } else if (mounted) {
            scaffoldMessenger.showSnackBar(
              SnackBar(
                content: Text(
                  '${AppString.weAreHavingTroubleOpeningTheLink} ${widget.activityLink}. ${AppString.pleaseTryAgainLater}.',
                ),
              ),
            );
          }
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.postBodyImage != AppImages.certificate)
            SocialImage(postBodyImage: widget.postBodyImage),
          Padding(
            padding: const EdgeInsets.fromLTRB(8.0, 8.0, 8.0, 1.0),
            child: Text(
              widget.activityLink ?? '',
              style: AppText.title_18_4.copyWith(
                color: AppColors.ceruleanBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
