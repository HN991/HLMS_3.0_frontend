import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppResponsive,
        ContentTheory,
        ContentVideoPlayer,
        ContentViewHeader;

class ContentViewSectionPage extends StatelessWidget {
  const ContentViewSectionPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        child: Container(
          // height: 500,
          margin: const EdgeInsets.only(bottom: 20),
          padding: AppResponsive.isDesktop(context)
              ? const EdgeInsets.all(16)
              : const EdgeInsets.all(0),
          decoration: BoxDecoration(
            border: Border.all(
              width: 2,
              color: AppColors.white,
            ),
            borderRadius: BorderRadius.circular(20),
            color: AppColors.white,
          ),
          // height: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              //header
              const ContentViewHeader(),
              //video/media
              Container(
                height: AppResponsive.isDesktop(context) ? 400 : 200,
                color: AppColors.blue,
                child: const ContentVideoPlayer(videoURL: AppImages.video),
              ),
              //theory
              if (!AppResponsive.isMobile(context)) const ContentTheory(),
              //mobile view
              if (AppResponsive.isMobile(context))
                const Column(
                  children: [
                    // ToggleMobileContentBar(),
                    SizedBox(
                      height: 10,
                    ),
                    // ContentList(), //commented out for now, will change later
                    ContentTheory(),
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }
}
