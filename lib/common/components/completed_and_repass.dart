import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString;

class CompletedAndRepass extends StatelessWidget {
  final void Function() onTapped;
  final TextStyle? rePassTextStyle;
  final TextStyle? completedTextStyle;

  const CompletedAndRepass({
    super.key,
    required this.onTapped,
    this.rePassTextStyle,
    this.completedTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15, top: 5, bottom: 5, left: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 15),
            padding: const EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 5,
            ),
            decoration: BoxDecoration(
                color: AppColors.mediumGreen,
                borderRadius: BorderRadius.circular(30)),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(
                      Icons.done,
                      color: AppColors.white,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      AppString.completed,
                      style: completedTextStyle,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 15),
            padding: const EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 5,
            ),
            decoration: BoxDecoration(
                color: AppColors.blue, borderRadius: BorderRadius.circular(30)),
            child: Center(
              child: InkWell(
                onTap: onTapped,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(
                        Icons.play_arrow_rounded,
                        color: AppColors.white,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        AppString.rePass,
                        style: rePassTextStyle,
                      ),
                    ],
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
