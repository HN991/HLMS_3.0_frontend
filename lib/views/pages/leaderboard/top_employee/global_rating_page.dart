import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText, TitleName;

class GlobalRatingPage extends StatelessWidget {
  const GlobalRatingPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: !AppResponsive.isDesktop(context)
          ? const EdgeInsets.only(bottom: 8.0)
          : const EdgeInsets.only(bottom: 0.0),
      child: Column(
        children: [
          Container(
            color: AppColors.white,
            height: 70.0,
            child: const Padding(
              padding: EdgeInsets.fromLTRB(28.0, 18.0, 3.0, 0.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Column(children: [
                  Row(
                    children: [
                      TitleName(
                        title: AppString.globalRating,
                        fontStyle: AppText.title_24_7,
                      )
                    ],
                  ),
                ]),
              ),
            ),
          ),

          // Global rating user list
          Container(
            color: AppColors.white,
            height: 730.0,
            child: Scrollbar(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Container(
                  height: 730.0,
                ),
              ),
            ),
          ),

          // User
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.04),
                  spreadRadius: 0,
                  blurRadius: 3,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
              child: Container(
                height: 97,
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: AppColors.lavanderLight,
                      width: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
