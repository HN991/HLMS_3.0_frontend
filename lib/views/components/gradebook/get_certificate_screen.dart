import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppCustomResponsive, AppString, AppText;

class GetCertificateScreen extends StatelessWidget {
  final bool isCertificatePending;
  const GetCertificateScreen({
    super.key,
    required this.isCertificatePending,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 480,
      height: AppCustomResponsive.isMobileLarge(context) ||
              AppCustomResponsive.isTabletSmall(context)
          ? 218
          : 223,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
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
                color: AppColors.frenchGrey,
                iconSize: 27,
                padding: const EdgeInsets.symmetric(horizontal: 0.0),
                alignment: Alignment.topRight,
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(AppString.unlockYourCertificate,
              style: AppText.title_16_4.copyWith(color: AppColors.bodyText)),
          const SizedBox(height: 24),
          Container(
            width: MediaQuery.of(context).size.width * 0.9,
            height: 48.0,
            color: AppColors.white,
            child: ElevatedButton(
              onPressed: () {
                // Handle button press
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                    side: const BorderSide(color: AppColors.lavanderLight),
                  ),
                  elevation: 0),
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
