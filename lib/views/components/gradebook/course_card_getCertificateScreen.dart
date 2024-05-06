import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class CourseCardGetCertificateScreen extends StatelessWidget {
  final bool isCertificatePending;
  const CourseCardGetCertificateScreen({
    Key? key,
    required this.isCertificatePending,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 390,
      width: 480,
      height: 218,
      decoration: BoxDecoration(
        color: AppColors.antiflashWhite,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                // 'Get Certificate',
                isCertificatePending
                    ? AppString.certificatePending
                    : AppString.getCertificate,
                style: AppText.title_18_7.copyWith(color: AppColors.spaceCadet),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.close),
                color: AppColors.spaceCadet,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(AppString.unlockYourCertificate,
              style: AppText.title_16_4.copyWith(color: AppColors.bodyText)),
          const SizedBox(height: 24),
          Container(
            width: 342.0,
            height: 48.0,
            color: AppColors.antiflashWhite,
            child: ElevatedButton(
              onPressed: () {
                // Handle button press
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.antiflashWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                  side: const BorderSide(color: AppColors.lavanderLight),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppString.gotIt,
                    style: AppText.title_14_5
                        .copyWith(color: AppColors.spaceCadet),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
