import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText, LinearPercentIndicator;

class UserProgressBar extends StatelessWidget {
  const UserProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppResponsive.isMobile(context)
          ? const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0)
          : const EdgeInsets.all(16.0),
      child: Column(
        children: [
          LinearPercentIndicator(
            animation: true,
            lineHeight: 25.0,
            animationDuration: 2000,
            percent: 0.9,
            center: const Text("90.0%"),
            barRadius: const Radius.elliptical(20, 20),
            progressColor: const Color.fromRGBO(72, 185, 54, 1),
            backgroundColor: Colors.white,
          ),
          Padding(
            padding: AppResponsive.isMobile(context)
                ? const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0)
                : const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(children: [
                    const TextSpan(
                      text: 'XP 768/',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    TextSpan(
                      text: '1000',
                      style: AppText.title_14_7.copyWith(
                        color: AppColors.white.withOpacity(.38),
                      ),
                    ),
                  ]),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        text: '242 XP',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      TextSpan(
                        text: AppString.toLevelUp,
                        style: AppText.title_14_7.copyWith(
                          color: AppColors.white.withOpacity(.38),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
